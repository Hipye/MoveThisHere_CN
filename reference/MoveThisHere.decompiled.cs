using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.Reflection;
using System.Runtime.CompilerServices;
using System.Runtime.InteropServices;
using System.Runtime.Versioning;
using HarmonyLib;
using KMod;
using KSerialization;
using STRINGS;
using TUNING;
using UnityEngine;

[assembly: CompilationRelaxations(8)]
[assembly: RuntimeCompatibility(WrapNonExceptionThrows = true)]
[assembly: Debuggable(DebuggableAttribute.DebuggingModes.Default | DebuggableAttribute.DebuggingModes.DisableOptimizations | DebuggableAttribute.DebuggingModes.IgnoreSymbolStoreSequencePoints | DebuggableAttribute.DebuggingModes.EnableEditAndContinue)]
[assembly: AssemblyTitle("MoveThisHere")]
[assembly: AssemblyDescription("")]
[assembly: AssemblyConfiguration("")]
[assembly: AssemblyCompany("")]
[assembly: AssemblyProduct("MoveThisHere")]
[assembly: AssemblyCopyright("Copyright ©  2021")]
[assembly: AssemblyTrademark("")]
[assembly: ComVisible(false)]
[assembly: Guid("9e353b21-1202-4f56-b5e0-e6e35fd49d3c")]
[assembly: AssemblyFileVersion("1.0.0.0")]
[assembly: TargetFramework(".NETFramework,Version=v4.7.1", FrameworkDisplayName = ".NET Framework 4.7.1")]
[assembly: AssemblyVersion("1.0.0.0")]
namespace MoveThisHere;

public class HaulingPoint : KMonoBehaviour, ISim1000ms, ISingleSliderControl, ISliderControl
{
	[MyCmpGet]
	private Storage storage;

	[Serialize]
	public bool allowManualPumpingStationFetching;

	[Serialize]
	private float userMaxCapacity = float.PositiveInfinity;

	[Serialize]
	private bool willSelfDestruct = false;

	[Serialize]
	public bool willSpill = false;

	private Tag[] forbidden_tags;

	public float totalMaxCapacity;

	protected FilteredStorageHaulingPoint filteredStorage;

	public string choreTypeID = ((Resource)Db.Get().ChoreTypes.StorageFetch).Id;

	private static readonly IntraObjectHandler<HaulingPoint> OnCopySettingsDelegate = new IntraObjectHandler<HaulingPoint>((Action<HaulingPoint, object>)((HaulingPoint component, object data) =>
	{
		component.OnCopySettings(data);
	}));

	private static readonly IntraObjectHandler<HaulingPoint> OnRefreshUserMenuDelegate = new IntraObjectHandler<HaulingPoint>((Action<HaulingPoint, object>)((HaulingPoint component, object data) =>
	{
		component.OnRefreshUserMenu(data);
	}));

	public string SliderTitleKey => "Maximum Capacity";

	public string SliderUnits => LocString.op_Implicit(GameUtil.GetCurrentMassUnit(false));

	public float AmountStored => storage.MassStored();

	public float GetSliderMax(int index)
	{
		return totalMaxCapacity;
	}

	public float GetSliderMin(int index)
	{
		return 0f;
	}

	public float GetSliderValue(int index)
	{
		return userMaxCapacity;
	}

	public string GetSliderTooltip(int index)
	{
		return "Maximum mass to bring to this Hauling Point";
	}

	public string GetSliderTooltipKey(int index)
	{
		return "";
	}

	public void SetSliderValue(float value, int index)
	{
		if (value != userMaxCapacity)
		{
			if (value > 100f)
			{
				value = (float)Math.Round((decimal)value);
			}
			storage.capacityKg = value;
			userMaxCapacity = value;
			filteredStorage.FilterChanged();
		}
	}

	public int SliderDecimalPlaces(int index)
	{
		return 3;
	}

	protected override void OnPrefabInit()
	{
		Initialize(use_logic_meter: false);
	}

	protected void Initialize(bool use_logic_meter)
	{
		//IL_002f: Unknown result type (might be due to invalid IL or missing references)
		//IL_0034: Unknown result type (might be due to invalid IL or missing references)
		((KMonoBehaviour)this).OnPrefabInit();
		ChoreType fetch_chore_type = ((ResourceSet<ChoreType>)(object)Db.Get().ChoreTypes).Get(choreTypeID);
		forbidden_tags = (allowManualPumpingStationFetching ? new Tag[0] : new Tag[1] { GameTags.LiquidSource });
		filteredStorage = new FilteredStorageHaulingPoint((KMonoBehaviour)(object)this, forbidden_tags, null, use_logic_meter, fetch_chore_type);
		((KMonoBehaviour)this).Subscribe<HaulingPoint>(-905833192, OnCopySettingsDelegate);
		((KMonoBehaviour)this).Subscribe<HaulingPoint>(493375141, OnRefreshUserMenuDelegate);
	}

	protected override void OnSpawn()
	{
		//IL_004d: Unknown result type (might be due to invalid IL or missing references)
		//IL_0052: Unknown result type (might be due to invalid IL or missing references)
		((KMonoBehaviour)this).OnSpawn();
		if (userMaxCapacity >= totalMaxCapacity)
		{
			userMaxCapacity = totalMaxCapacity;
		}
		storage.capacityKg = userMaxCapacity;
		forbidden_tags = (allowManualPumpingStationFetching ? new Tag[0] : new Tag[1] { GameTags.LiquidSource });
		filteredStorage.SetForbiddenTags(forbidden_tags);
		filteredStorage.FilterChanged();
	}

	private void OnChangeAllowManualPumpingStationFetching()
	{
		//IL_0021: Unknown result type (might be due to invalid IL or missing references)
		//IL_0026: Unknown result type (might be due to invalid IL or missing references)
		allowManualPumpingStationFetching = !allowManualPumpingStationFetching;
		forbidden_tags = (allowManualPumpingStationFetching ? new Tag[0] : new Tag[1] { GameTags.LiquidSource });
		filteredStorage.SetForbiddenTags(forbidden_tags);
		filteredStorage.FilterChanged();
	}

	private void OnChangeWillSpill()
	{
		willSpill = !willSpill;
	}

	private void ToggleWillSelfDestruct()
	{
		willSelfDestruct = !willSelfDestruct;
	}

	protected override void OnCleanUp()
	{
		filteredStorage.CleanUp();
	}

	private void OnCopySettings(object data)
	{
		//IL_0002: Unknown result type (might be due to invalid IL or missing references)
		//IL_0008: Expected Obj, but got Unknown
		//IL_0085: Unknown result type (might be due to invalid IL or missing references)
		//IL_008a: Unknown result type (might be due to invalid IL or missing references)
		GameObject val = (GameObject)data;
		if (!((Object)(object)val == (Object)null))
		{
			HaulingPoint component = val.GetComponent<HaulingPoint>();
			if (!((Object)(object)component == (Object)null))
			{
				userMaxCapacity = component.userMaxCapacity;
				storage.capacityKg = userMaxCapacity;
				willSelfDestruct = component.willSelfDestruct;
				willSpill = component.willSpill;
				allowManualPumpingStationFetching = component.allowManualPumpingStationFetching;
				forbidden_tags = (allowManualPumpingStationFetching ? new Tag[0] : new Tag[1] { GameTags.LiquidSource });
				filteredStorage.SetForbiddenTags(forbidden_tags);
				filteredStorage.FilterChanged();
			}
		}
	}

	private void OnRefreshUserMenu(object data)
	{
		//IL_006c: Unknown result type (might be due to invalid IL or missing references)
		//IL_0037: Unknown result type (might be due to invalid IL or missing references)
		//IL_0072: Expected Obj, but got Unknown
		//IL_00e5: Unknown result type (might be due to invalid IL or missing references)
		//IL_00ba: Unknown result type (might be due to invalid IL or missing references)
		//IL_00eb: Expected Obj, but got Unknown
		//IL_015e: Unknown result type (might be due to invalid IL or missing references)
		//IL_0133: Unknown result type (might be due to invalid IL or missing references)
		//IL_0164: Expected Obj, but got Unknown
		ButtonInfo val = (allowManualPumpingStationFetching ? new ButtonInfo("action_bottler_delivery", LocString.op_Implicit(DENIED.NAME), (Action)OnChangeAllowManualPumpingStationFetching, (Action)278, (Action<GameObject>)null, (Action<ButtonInfo>)null, (Texture)null, LocString.op_Implicit(DENIED.TOOLTIP), true) : new ButtonInfo("action_bottler_delivery", LocString.op_Implicit(ALLOWED.NAME), (Action)OnChangeAllowManualPumpingStationFetching, (Action)278, (Action<GameObject>)null, (Action<ButtonInfo>)null, (Texture)null, LocString.op_Implicit(ALLOWED.TOOLTIP), true));
		Game.Instance.userMenu.AddButton(((Component)this).gameObject, val, 0.4f);
		ButtonInfo val2 = (willSelfDestruct ? new ButtonInfo("action_empty_contents", "Disable Auto-Drop", (Action)ToggleWillSelfDestruct, (Action)278, (Action<GameObject>)null, (Action<ButtonInfo>)null, (Texture)null, "Cancel automatic emptying when full", true) : new ButtonInfo("action_empty_contents", "Enable Auto-Drop", (Action)ToggleWillSelfDestruct, (Action)278, (Action<GameObject>)null, (Action<ButtonInfo>)null, (Texture)null, "When enabled, automatically remove hauling point and drop items when storage is full", true));
		Game.Instance.userMenu.AddButton(((Component)this).gameObject, val2, 1f);
		ButtonInfo val3 = (willSpill ? new ButtonInfo("action_bottler_delivery", "Disable Auto-Spill", (Action)OnChangeWillSpill, (Action)278, (Action<GameObject>)null, (Action<ButtonInfo>)null, (Texture)null, "Drop bottles of liquids and gasses rather than spilling into the world", true) : new ButtonInfo("action_bottler_delivery", "Enable Auto-Spill", (Action)OnChangeWillSpill, (Action)278, (Action<GameObject>)null, (Action<ButtonInfo>)null, (Texture)null, "When enabled, automatically spill liquids and gasses instead of dropping bottles when hauling point is removed", true));
		Game.Instance.userMenu.AddButton(((Component)this).gameObject, val3, 1f);
	}

	public void Sim1000ms(float dt)
	{
		if (willSelfDestruct && (double)(AmountStored / userMaxCapacity) >= 0.99)
		{
			((Component)this).GetComponentInParent<DeconstructableHaulingPoint>().OnDeconstruct();
		}
	}
}
public class DeconstructableHaulingPoint : Workable
{
	private static readonly IntraObjectHandler<DeconstructableHaulingPoint> OnRefreshUserMenuDelegate = new IntraObjectHandler<DeconstructableHaulingPoint>((Action<DeconstructableHaulingPoint, object>)((DeconstructableHaulingPoint component, object data) =>
	{
		component.OnRefreshUserMenu(data);
	}));

	private static readonly IntraObjectHandler<DeconstructableHaulingPoint> OnDeconstructDelegate = new IntraObjectHandler<DeconstructableHaulingPoint>((Action<DeconstructableHaulingPoint, object>)((DeconstructableHaulingPoint component, object data) =>
	{
		component.OnDeconstruct();
	}));

	private CellOffset[] placementOffsets
	{
		get
		{
			Building component = ((Component)this).GetComponent<Building>();
			if ((Object)(object)component != (Object)null)
			{
				return component.Def.PlacementOffsets;
			}
			Debug.Assert(false, (object)"There's some error with MoveThisHere mod that the developer doesn't understand", (Object)(object)this);
			return null;
		}
	}

	protected override void OnPrefabInit()
	{
		((Workable)this).OnPrefabInit();
		((KMonoBehaviour)this).Subscribe<DeconstructableHaulingPoint>(493375141, OnRefreshUserMenuDelegate);
		((KMonoBehaviour)this).Subscribe<DeconstructableHaulingPoint>(-111137758, OnRefreshUserMenuDelegate);
		((KMonoBehaviour)this).Subscribe<DeconstructableHaulingPoint>(-790448070, OnDeconstructDelegate);
		CellOffset[][] invertedStandardTable = OffsetGroups.InvertedStandardTable;
		CellOffset[] array = null;
		CellOffset[][] offsetTable = OffsetGroups.BuildReachabilityTable(placementOffsets, invertedStandardTable, array);
		((Workable)this).SetOffsetTable(offsetTable);
	}

	protected override void OnSpawn()
	{
		((Workable)this).OnSpawn();
	}

	public void OnDeconstruct()
	{
		//IL_001e: Unknown result type (might be due to invalid IL or missing references)
		//IL_0024: Unknown result type (might be due to invalid IL or missing references)
		Storage component = ((Component)this).GetComponent<Storage>();
		HaulingPoint component2 = ((Component)this).GetComponent<HaulingPoint>();
		component.DropAll(component2.willSpill, component2.willSpill, default(Vector3), true, (List<GameObject>)null);
		TracesExtesions.DeleteObject(((Component)this).gameObject);
	}

	private void OnRefreshUserMenu(object data)
	{
		//IL_0002: Unknown result type (might be due to invalid IL or missing references)
		//IL_0038: Unknown result type (might be due to invalid IL or missing references)
		//IL_003e: Expected Obj, but got Unknown
		if (!KPrefabIDExtensions.HasTag((Component)(object)this, GameTags.Stored))
		{
			ButtonInfo val = new ButtonInfo("action_deconstruct", "Remove", (Action)OnDeconstruct, (Action)278, (Action<GameObject>)null, (Action<ButtonInfo>)null, (Texture)null, "Remove this hauling point and drop all items here", true);
			Game.Instance.userMenu.AddButton(((Component)this).gameObject, val, 0f);
		}
	}
}
public class FilteredStorageHaulingPoint
{
	public static readonly HashedString FULL_PORT_ID = HashedString.op_Implicit("FULL");

	private KMonoBehaviour root;

	private FetchList2 fetchList;

	private IUserControlledCapacity capacityControl;

	private TreeFilterable filterable;

	private Storage storage;

	private MeterController meter;

	private MeterController logicMeter;

	private Tag[] forbiddenTags;

	private bool hasMeter = true;

	private bool useLogicMeter;

	private ChoreType choreType;

	public void SetHasMeter(bool has_meter)
	{
		hasMeter = has_meter;
	}

	public FilteredStorageHaulingPoint(KMonoBehaviour root, Tag[] forbidden_tags, IUserControlledCapacity capacity_control, bool use_logic_meter, ChoreType fetch_chore_type)
	{
		this.root = root;
		forbiddenTags = forbidden_tags;
		capacityControl = capacity_control;
		useLogicMeter = use_logic_meter;
		choreType = fetch_chore_type;
		root.Subscribe(-1697596308, (Action<object>)OnStorageChanged);
		root.Subscribe(-543130682, (Action<object>)OnUserSettingsChanged);
		filterable = root.FindOrAdd<TreeFilterable>();
		TreeFilterable val = filterable;
		val.OnFilterChanged = (Action<HashSet<Tag>>)Delegate.Combine(val.OnFilterChanged, new Action<HashSet<Tag>>(OnFilterChanged));
		storage = ((Component)root).GetComponent<Storage>();
		((KMonoBehaviour)storage).Subscribe(644822890, (Action<object>)OnOnlyFetchMarkedItemsSettingChanged);
		((KMonoBehaviour)storage).Subscribe(-1852328367, (Action<object>)OnFunctionalChanged);
	}

	private void OnOnlyFetchMarkedItemsSettingChanged(object data)
	{
		OnFilterChanged(filterable.GetTags());
	}

	private void CreateMeter()
	{
		//IL_003b: Unknown result type (might be due to invalid IL or missing references)
		//IL_0045: Expected Obj, but got Unknown
		if (hasMeter)
		{
			meter = new MeterController((KAnimControllerBase)(object)((Component)root).GetComponent<KBatchedAnimController>(), "meter_target", "meter", (Offset)0, (SceneLayer)(-2), new string[2] { "meter_frame", "meter_level" });
		}
	}

	private void CreateLogicMeter()
	{
		//IL_002a: Unknown result type (might be due to invalid IL or missing references)
		//IL_0034: Expected Obj, but got Unknown
		if (hasMeter)
		{
			logicMeter = new MeterController((KAnimControllerBase)(object)((Component)root).GetComponent<KBatchedAnimController>(), "logicmeter_target", "logicmeter", (Offset)0, (SceneLayer)(-2), Array.Empty<string>());
		}
	}

	public void CleanUp()
	{
		if ((Object)(object)filterable != (Object)null)
		{
			TreeFilterable val = filterable;
			val.OnFilterChanged = (Action<HashSet<Tag>>)Delegate.Remove(val.OnFilterChanged, new Action<HashSet<Tag>>(OnFilterChanged));
		}
		if (fetchList != null)
		{
			fetchList.Cancel("Parent destroyed");
		}
	}

	public void FilterChanged()
	{
		if (hasMeter)
		{
			if (meter == null)
			{
				CreateMeter();
			}
			if (logicMeter == null && useLogicMeter)
			{
				CreateLogicMeter();
			}
		}
		OnFilterChanged(filterable.GetTags());
		UpdateMeter();
	}

	private void OnUserSettingsChanged(object data)
	{
		OnFilterChanged(filterable.GetTags());
		UpdateMeter();
	}

	private void OnStorageChanged(object data)
	{
		if (fetchList == null)
		{
			OnFilterChanged(filterable.GetTags());
		}
		UpdateMeter();
	}

	private void OnFunctionalChanged(object data)
	{
		OnFilterChanged(filterable.GetTags());
	}

	private void UpdateMeter()
	{
		float maxCapacityMinusStorageMargin = GetMaxCapacityMinusStorageMargin();
		float positionPercent = Mathf.Clamp01(GetAmountStored() / maxCapacityMinusStorageMargin);
		if (meter != null)
		{
			meter.SetPositionPercent(positionPercent);
		}
	}

	public bool IsFull()
	{
		float maxCapacityMinusStorageMargin = GetMaxCapacityMinusStorageMargin();
		float num = Mathf.Clamp01(GetAmountStored() / maxCapacityMinusStorageMargin);
		if (meter != null)
		{
			meter.SetPositionPercent(num);
		}
		if (!(num >= 1f))
		{
			return false;
		}
		return true;
	}

	private void OnFetchComplete()
	{
		OnFilterChanged(filterable.GetTags());
	}

	private float GetMaxCapacity()
	{
		float num = storage.capacityKg;
		if (capacityControl != null)
		{
			num = Mathf.Min(num, capacityControl.UserMaxCapacity);
		}
		return num;
	}

	private float GetMaxCapacityMinusStorageMargin()
	{
		return GetMaxCapacity() - storage.storageFullMargin;
	}

	private float GetAmountStored()
	{
		float result = storage.MassStored();
		if (capacityControl != null)
		{
			result = capacityControl.AmountStored;
		}
		return result;
	}

	private bool IsFunctional()
	{
		Operational component = ((Component)storage).GetComponent<Operational>();
		if (!((Object)(object)component == (Object)null))
		{
			return component.IsFunctional;
		}
		return true;
	}

	public void SetForbiddenTags(Tag[] forbidden_tags)
	{
		forbiddenTags = forbidden_tags;
	}

	private void OnFilterChanged(HashSet<Tag> tags)
	{
		//IL_0092: Unknown result type (might be due to invalid IL or missing references)
		//IL_009c: Expected Obj, but got Unknown
		bool flag = tags != null && tags.Count != 0;
		if (fetchList != null)
		{
			fetchList.Cancel("");
			fetchList = null;
		}
		float maxCapacityMinusStorageMargin = GetMaxCapacityMinusStorageMargin();
		float amountStored = GetAmountStored();
		float num = Mathf.Max(0f, maxCapacityMinusStorageMargin - amountStored);
		if (((num > 0f) & flag) && IsFunctional())
		{
			num = Mathf.Max(0f, GetMaxCapacity() - amountStored);
			fetchList = new FetchList2(storage, choreType);
			fetchList.ShowStatusItem = false;
			fetchList.Add(tags, forbiddenTags, num, (State)1);
			fetchList.Submit((Action)OnFetchComplete, false);
		}
	}

	public void SetLogicMeter(bool on)
	{
		if (logicMeter != null)
		{
			logicMeter.SetPositionPercent(on ? 1f : 0f);
		}
	}

	static FilteredStorageHaulingPoint()
	{
		//IL_0005: Unknown result type (might be due to invalid IL or missing references)
		//IL_000a: Unknown result type (might be due to invalid IL or missing references)
	}
}
public class HaulingPointConfig : IBuildingConfig
{
	public const string Id = "HaulingPoint";

	public const string DisplayName = "Hauling Point";

	public const string Description = "Relocate selected items here, then deconstruct to drop them on the ground.";

	public const string Effect = "A temporary designation to bring items to a specific place.";

	public const string DeconstructButtonText = "Remove";

	public const string DeconstructButtonTooltip = "Remove this hauling point and drop all items here";

	public const string SelfDestructButtonText = "Enable Auto-Drop";

	public const string SelfDestructButtonTooltip = "When enabled, automatically remove hauling point and drop items when storage is full";

	public const string SelfDestructButtonCancelText = "Disable Auto-Drop";

	public const string SelfDestructButtonCancelTooltip = "Cancel automatic emptying when full";

	public const string SpillButtonText = "Enable Auto-Spill";

	public const string SpillButtonTooltip = "When enabled, automatically spill liquids and gasses instead of dropping bottles when hauling point is removed";

	public const string SpillButtonCancelText = "Disable Auto-Spill";

	public const string SpillButtonCancelTooltip = "Drop bottles of liquids and gasses rather than spilling into the world";

	public override BuildingDef CreateBuildingDef()
	{
		//IL_002d: Unknown result type (might be due to invalid IL or missing references)
		//IL_0032: Unknown result type (might be due to invalid IL or missing references)
		//IL_0033: Unknown result type (might be due to invalid IL or missing references)
		//IL_0038: Unknown result type (might be due to invalid IL or missing references)
		float[] array = new float[1] { 1f };
		string[] aNY_BUILDABLE = MATERIALS.ANY_BUILDABLE;
		EffectorValues nONE = NOISE_POLLUTION.NONE;
		BuildingDef val = BuildingTemplates.CreateBuildingDef("HaulingPoint", 1, 1, "haulingpoint_kanim", 30, 3f, array, aNY_BUILDABLE, 9999f, (BuildLocationRule)0, PENALTY.TIER1, nONE, 0.2f);
		val.Floodable = false;
		val.AudioCategory = "Metal";
		val.Overheatable = false;
		val.Repairable = false;
		val.Disinfectable = false;
		val.Invincible = true;
		return val;
	}

	public override void ConfigureBuildingTemplate(GameObject go, Tag prefab_tag)
	{
		//IL_0010: Unknown result type (might be due to invalid IL or missing references)
		//IL_0079: Unknown result type (might be due to invalid IL or missing references)
		SoundEventVolumeCache.instance.AddVolume("storagelocker_kanim", "StorageLocker_Hit_metallic_low", NOISY.TIER1);
		Prioritizable.AddRef(go);
		Storage val = EntityTemplateExtensions.AddOrGet<Storage>(go);
		val.showInUI = true;
		val.allowItemRemoval = false;
		val.showDescriptor = true;
		val.storageFilters = STORAGEFILTERS.NOT_EDIBLE_SOLIDS.Concat(STORAGEFILTERS.FOOD).Concat(STORAGEFILTERS.LIQUIDS).Concat(STORAGEFILTERS.GASES)
			.ToList();
		val.storageFullMargin = 0f;
		val.fetchCategory = (FetchCategory)1;
		val.showCapacityStatusItem = true;
		val.showCapacityAsMainStatus = true;
		EntityTemplateExtensions.AddOrGet<HaulingPoint>(go).totalMaxCapacity = 20000f;
		EntityTemplateExtensions.AddOrGetDef<Def>(go);
		Object.Destroy((Object)(object)EntityTemplateExtensions.AddOrGet<Reconstructable>(go));
		Object.Destroy((Object)(object)EntityTemplateExtensions.AddOrGet<Deconstructable>(go));
		EntityTemplateExtensions.AddOrGet<DeconstructableHaulingPoint>(go);
	}

	public override void DoPostConfigureComplete(GameObject go)
	{
		EntityTemplateExtensions.AddOrGetDef<Def>(go);
	}
}
public class MoveThisHere_Patch : UserMod2
{
	public static class MoveThisHerePatches
	{
		[HarmonyPatch(typeof(GeneratedBuildings))]
		[HarmonyPatch("LoadGeneratedBuildings")]
		public static class GeneratedBuildings_LoadGeneratedBuildings_Patch
		{
			public static void Prefix()
			{
				//IL_0020: Unknown result type (might be due to invalid IL or missing references)
				Utils.AddBuildingStrings("HaulingPoint", "Hauling Point", "Relocate selected items here, then deconstruct to drop them on the ground.", "A temporary designation to bring items to a specific place.");
				Utils.AddPlan(HashedString.op_Implicit("Base"), "storage", "HaulingPoint", "StorageLocker");
			}
		}

		[HarmonyPatch(typeof(ProductInfoScreen))]
		[HarmonyPatch("SetMaterials")]
		public static class ProductInfoScreen_SetMaterials_Patch
		{
			public static void Postfix(BuildingDef def, ref ProductInfoScreen __instance)
			{
				if (((Object)def).name == "HaulingPoint")
				{
					((Component)__instance.materialSelectionPanel).gameObject.SetActive(false);
				}
			}
		}

		[HarmonyPatch(typeof(ResourceRemainingDisplayScreen))]
		[HarmonyPatch("GetString")]
		public static class ResourceRemainingDisplayScreen_Patch
		{
			public static string Postfix(string __result, Recipe ___currentRecipe)
			{
				if (___currentRecipe.Ingredients[0].amount == 1f && ((Object)((Component)BuildTool.Instance).GetComponent<BuildToolHoverTextCard>().currentDef).name == "HaulingPoint")
				{
					__result = "No resources required";
				}
				return __result;
			}
		}

		[HarmonyPatch(typeof(BuildingDef))]
		[HarmonyPatch("Instantiate")]
		public static class BuildingDef_Instantiate_Patch
		{
			public static bool Prefix(Vector3 pos, Orientation orientation, IList<Tag> selected_elements, int layer, BuildingDef __instance, ref GameObject __result)
			{
				//IL_0026: Unknown result type (might be due to invalid IL or missing references)
				//IL_0033: Unknown result type (might be due to invalid IL or missing references)
				//IL_0039: Unknown result type (might be due to invalid IL or missing references)
				if (((Object)__instance).name != "HaulingPoint")
				{
					return true;
				}
				selected_elements[0] = TagManager.Create("Vacuum");
				__instance.Build(Grid.PosToCell(pos), orientation, (Storage)null, selected_elements, 293.15f, false, GameClock.Instance.GetTime());
				return false;
			}
		}
	}
}
public static class Utils
{
	public static void AddBuildingStrings(string buildingId, string name, string description, string effect)
	{
		Strings.Add(new string[2]
		{
			"STRINGS.BUILDINGS.PREFABS." + buildingId.ToUpperInvariant() + ".NAME",
			UI.FormatAsLink(name, buildingId)
		});
		Strings.Add(new string[2]
		{
			"STRINGS.BUILDINGS.PREFABS." + buildingId.ToUpperInvariant() + ".DESC",
			description
		});
		Strings.Add(new string[2]
		{
			"STRINGS.BUILDINGS.PREFABS." + buildingId.ToUpperInvariant() + ".EFFECT",
			effect
		});
	}

	public static void AddPlan(HashedString category, string subcategory, string idBuilding, string addAfter = null)
	{
		//IL_000c: Unknown result type (might be due to invalid IL or missing references)
		//IL_000d: Unknown result type (might be due to invalid IL or missing references)
		//IL_0036: Unknown result type (might be due to invalid IL or missing references)
		//IL_003b: Unknown result type (might be due to invalid IL or missing references)
		//IL_003d: Unknown result type (might be due to invalid IL or missing references)
		//IL_003e: Unknown result type (might be due to invalid IL or missing references)
		//IL_0043: Unknown result type (might be due to invalid IL or missing references)
		//IL_004e: Unknown result type (might be due to invalid IL or missing references)
		//IL_007a: Unknown result type (might be due to invalid IL or missing references)
		HashedString val = category;
		Debug.Log((object)("Adding " + idBuilding + " to category " + ((object)val/*cast due to constrained. prefix*/).ToString()));
		foreach (PlanInfo item in BUILDINGS.PLANORDER)
		{
			if (item.category == category)
			{
				AddPlanToCategory(item, subcategory, idBuilding, addAfter);
				return;
			}
		}
		Debug.Log((object)$"Unknown build menu category: ${category}");
	}

	private static void AddPlanToCategory(PlanInfo menu, string subcategory, string idBuilding, string addAfter = null)
	{
		//IL_0001: Unknown result type (might be due to invalid IL or missing references)
		List<KeyValuePair<string, string>> buildingAndSubcategoryData = menu.buildingAndSubcategoryData;
		if (buildingAndSubcategoryData == null)
		{
			return;
		}
		if (addAfter == null)
		{
			buildingAndSubcategoryData.Add(new KeyValuePair<string, string>(idBuilding, subcategory));
			return;
		}
		int num = buildingAndSubcategoryData.IndexOf(new KeyValuePair<string, string>(addAfter, subcategory));
		if (num == -1)
		{
			Debug.Log((object)("Could not find building " + subcategory + "/" + addAfter + " to add " + idBuilding + " after. Adding at the end !"));
			buildingAndSubcategoryData.Add(new KeyValuePair<string, string>(idBuilding, subcategory));
		}
		else
		{
			buildingAndSubcategoryData.Insert(num + 1, new KeyValuePair<string, string>(idBuilding, subcategory));
		}
	}
}
