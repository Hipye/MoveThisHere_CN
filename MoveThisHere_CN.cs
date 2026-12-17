using System;
using System.Collections.Generic;
using System.Linq;
using HarmonyLib;
using KMod;
using KSerialization;
using STRINGS;
using TMPro;
using TUNING;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

namespace MoveThisHere
{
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

		public string choreTypeID = Db.Get().ChoreTypes.StorageFetch.Id;

		private static readonly EventSystem.IntraObjectHandler<HaulingPoint> OnCopySettingsDelegate = new EventSystem.IntraObjectHandler<HaulingPoint>((HaulingPoint component, object data) =>
		{
			component.OnCopySettings(data);
		});

		private static readonly EventSystem.IntraObjectHandler<HaulingPoint> OnRefreshUserMenuDelegate = new EventSystem.IntraObjectHandler<HaulingPoint>((HaulingPoint component, object data) =>
		{
			component.OnRefreshUserMenu(data);
		});

		public string SliderTitleKey => "最大容量";

		public string SliderUnits => GameUtil.GetCurrentMassUnit(false);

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
			return "搬运到此搬运点的最大质量";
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

		public override void OnPrefabInit()
		{
			Initialize(use_logic_meter: false);
		}

		protected void Initialize(bool use_logic_meter)
		{
			base.OnPrefabInit();
			ChoreType fetch_chore_type = Db.Get().ChoreTypes.Get(choreTypeID);
			forbidden_tags = (allowManualPumpingStationFetching ? new Tag[0] : new Tag[1] { GameTags.LiquidSource });
			filteredStorage = new FilteredStorageHaulingPoint(this, forbidden_tags, null, use_logic_meter, fetch_chore_type);
			Subscribe<HaulingPoint>(-905833192, OnCopySettingsDelegate);
			Subscribe<HaulingPoint>(493375141, OnRefreshUserMenuDelegate);
		}

		public override void OnSpawn()
		{
			base.OnSpawn();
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

		public override void OnCleanUp()
		{
			filteredStorage.CleanUp();
		}

		private void OnCopySettings(object data)
		{
			GameObject val = (GameObject)data;
			if (val != null)
			{
				HaulingPoint component = val.GetComponent<HaulingPoint>();
				if (component != null)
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
			KIconButtonMenu.ButtonInfo val = (allowManualPumpingStationFetching ? new KIconButtonMenu.ButtonInfo("action_bottler_delivery", STRINGS.UI.USERMENUACTIONS.MANUAL_PUMP_DELIVERY.DENIED.NAME, OnChangeAllowManualPumpingStationFetching, (global::Action)278, null, null, null, STRINGS.UI.USERMENUACTIONS.MANUAL_PUMP_DELIVERY.DENIED.TOOLTIP, true) : new KIconButtonMenu.ButtonInfo("action_bottler_delivery", STRINGS.UI.USERMENUACTIONS.MANUAL_PUMP_DELIVERY.ALLOWED.NAME, OnChangeAllowManualPumpingStationFetching, (global::Action)278, null, null, null, STRINGS.UI.USERMENUACTIONS.MANUAL_PUMP_DELIVERY.ALLOWED.TOOLTIP, true));
			Game.Instance.userMenu.AddButton(gameObject, val, 0.4f);
			KIconButtonMenu.ButtonInfo val2 = (willSelfDestruct ? new KIconButtonMenu.ButtonInfo("action_empty_contents", HaulingPointConfig.SelfDestructButtonCancelText, ToggleWillSelfDestruct, (global::Action)278, null, null, null, HaulingPointConfig.SelfDestructButtonCancelTooltip, true) : new KIconButtonMenu.ButtonInfo("action_empty_contents", HaulingPointConfig.SelfDestructButtonText, ToggleWillSelfDestruct, (global::Action)278, null, null, null, HaulingPointConfig.SelfDestructButtonTooltip, true));
			Game.Instance.userMenu.AddButton(gameObject, val2, 1f);
			KIconButtonMenu.ButtonInfo val3 = (willSpill ? new KIconButtonMenu.ButtonInfo("action_bottler_delivery", HaulingPointConfig.SpillButtonCancelText, OnChangeWillSpill, (global::Action)278, null, null, null, HaulingPointConfig.SpillButtonCancelTooltip, true) : new KIconButtonMenu.ButtonInfo("action_bottler_delivery", HaulingPointConfig.SpillButtonText, OnChangeWillSpill, (global::Action)278, null, null, null, HaulingPointConfig.SpillButtonTooltip, true));
			Game.Instance.userMenu.AddButton(gameObject, val3, 1f);
		}

		public void Sim1000ms(float dt)
		{
			if (willSelfDestruct && (double)(AmountStored / userMaxCapacity) >= 0.99)
			{
				GetComponentInParent<DeconstructableHaulingPoint>().OnDeconstruct();
			}
		}
	}

	public class DeconstructableHaulingPoint : Workable
	{
		private static readonly EventSystem.IntraObjectHandler<DeconstructableHaulingPoint> OnRefreshUserMenuDelegate = new EventSystem.IntraObjectHandler<DeconstructableHaulingPoint>((DeconstructableHaulingPoint component, object data) =>
		{
			component.OnRefreshUserMenu(data);
		});

		private static readonly EventSystem.IntraObjectHandler<DeconstructableHaulingPoint> OnDeconstructDelegate = new EventSystem.IntraObjectHandler<DeconstructableHaulingPoint>((DeconstructableHaulingPoint component, object data) =>
		{
			component.OnDeconstruct();
		});

		private CellOffset[] placementOffsets
		{
			get
			{
				Building component = GetComponent<Building>();
				if (component != null)
				{
					return component.Def.PlacementOffsets;
				}
				Debug.Assert(false, "There's some error with MoveThisHere mod that the developer doesn't understand", this);
				return null;
			}
		}

		public override void OnPrefabInit()
		{
			base.OnPrefabInit();
			Subscribe<DeconstructableHaulingPoint>(493375141, OnRefreshUserMenuDelegate);
			Subscribe<DeconstructableHaulingPoint>(-111137758, OnRefreshUserMenuDelegate);
			Subscribe<DeconstructableHaulingPoint>(-790448070, OnDeconstructDelegate);
			CellOffset[][] invertedStandardTable = OffsetGroups.InvertedStandardTable;
			CellOffset[] array = null;
			CellOffset[][] offsetTable = OffsetGroups.BuildReachabilityTable(placementOffsets, invertedStandardTable, array);
			SetOffsetTable(offsetTable);
		}

		public override void OnSpawn()
		{
			base.OnSpawn();
		}

		public void OnDeconstruct()
		{
			Storage component = GetComponent<Storage>();
			HaulingPoint component2 = GetComponent<HaulingPoint>();
			component.DropAll(component2.willSpill, component2.willSpill, default(Vector3), true, null);
			TracesExtesions.DeleteObject(gameObject);
		}

		private void OnRefreshUserMenu(object data)
		{
			if (!KPrefabIDExtensions.HasTag(this, GameTags.Stored))
			{
				KIconButtonMenu.ButtonInfo val = new KIconButtonMenu.ButtonInfo("action_deconstruct", HaulingPointConfig.DeconstructButtonText, OnDeconstruct, (global::Action)278, null, null, null, HaulingPointConfig.DeconstructButtonTooltip, true);
				Game.Instance.userMenu.AddButton(gameObject, val, 0f);
			}
		}
	}

	public class FilteredStorageHaulingPoint
	{
		public static readonly HashedString FULL_PORT_ID = new HashedString("FULL");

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
			storage = root.GetComponent<Storage>();
			storage.Subscribe(644822890, (Action<object>)OnOnlyFetchMarkedItemsSettingChanged);
			storage.Subscribe(-1852328367, (Action<object>)OnFunctionalChanged);
		}

		private void OnOnlyFetchMarkedItemsSettingChanged(object data)
		{
			OnFilterChanged(filterable.GetTags());
		}

		private void CreateMeter()
		{
			if (hasMeter)
			{
				meter = new MeterController(root.GetComponent<KBatchedAnimController>(), "meter_target", "meter", (Meter.Offset)0, (Grid.SceneLayer)(-2), new string[2] { "meter_frame", "meter_level" });
			}
		}

		private void CreateLogicMeter()
		{
			if (hasMeter)
			{
				logicMeter = new MeterController(root.GetComponent<KBatchedAnimController>(), "logicmeter_target", "logicmeter", (Meter.Offset)0, (Grid.SceneLayer)(-2), Array.Empty<string>());
			}
		}

		public void CleanUp()
		{
			if (filterable != null)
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
			Operational component = storage.GetComponent<Operational>();
			if (component != null)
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
				fetchList.Add(tags, forbiddenTags, num, Operational.State.Functional);
				fetchList.Submit(OnFetchComplete, false);
			}
		}

		public void SetLogicMeter(bool on)
		{
			if (logicMeter != null)
			{
				logicMeter.SetPositionPercent(on ? 1f : 0f);
			}
		}
	}

	public class HaulingPointConfig : IBuildingConfig
	{
		public const string Id = "HaulingPoint";

		public const string DisplayName = "搬运点";

		public const string Description = "将选中的物品搬运至此，然后拆除即可将其掉落在地上。";

		public const string Effect = "一种将物品运送到指定位置的临时标记。";

		public const string DeconstructButtonText = "移除";

		public const string DeconstructButtonTooltip = "移除该搬运点并将所有物品掉落在此处";

		public const string SelfDestructButtonText = "启用自动掉落";

		public const string SelfDestructButtonTooltip = "启用后，储物已满时自动移除搬运点并掉落物品";

		public const string SelfDestructButtonCancelText = "禁用自动掉落";

		public const string SelfDestructButtonCancelTooltip = "取消满载时的自动清空";

		public const string SpillButtonText = "启用自动倾倒";

		public const string SpillButtonTooltip = "启用后，移除搬运点时自动倾倒液体和气体，而不是掉落瓶装物";

		public const string SpillButtonCancelText = "禁用自动倾倒";

		public const string SpillButtonCancelTooltip = "掉落装有液体和气体的瓶子，而不是将其倾倒到世界中";

		public override BuildingDef CreateBuildingDef()
		{
			float[] array = new float[1] { 1f };
			string[] aNY_BUILDABLE = MATERIALS.ANY_BUILDABLE;
			EffectorValues nONE = NOISE_POLLUTION.NONE;
			BuildingDef val = BuildingTemplates.CreateBuildingDef("HaulingPoint", 1, 1, "haulingpoint_kanim", 30, 3f, array, aNY_BUILDABLE, 9999f, (BuildLocationRule)0, TUNING.BUILDINGS.DECOR.PENALTY.TIER1, nONE, 0.2f);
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
			SoundEventVolumeCache.instance.AddVolume("storagelocker_kanim", "StorageLocker_Hit_metallic_low", NOISE_POLLUTION.NOISY.TIER1);
			Prioritizable.AddRef(go);
			Storage val = go.AddOrGet<Storage>();
			val.showInUI = true;
			val.allowItemRemoval = false;
			val.showDescriptor = true;
			val.storageFilters = STORAGEFILTERS.NOT_EDIBLE_SOLIDS.Concat(STORAGEFILTERS.FOOD).Concat(STORAGEFILTERS.LIQUIDS).Concat(STORAGEFILTERS.GASES).ToList();
			val.storageFullMargin = 0f;
			val.fetchCategory = (Storage.FetchCategory)1;
			val.showCapacityStatusItem = true;
			val.showCapacityAsMainStatus = true;
			EntityTemplateExtensions.AddOrGet<HaulingPoint>(go).totalMaxCapacity = 20000f;
			EntityTemplateExtensions.AddOrGetDef<RocketUsageRestriction.Def>(go);
			UnityEngine.Object.Destroy(EntityTemplateExtensions.AddOrGet<Reconstructable>(go));
			UnityEngine.Object.Destroy(EntityTemplateExtensions.AddOrGet<Deconstructable>(go));
			EntityTemplateExtensions.AddOrGet<DeconstructableHaulingPoint>(go);
		}

		public override void DoPostConfigureComplete(GameObject go)
		{
			EntityTemplateExtensions.AddOrGetDef<StorageController.Def>(go);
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
					Utils.AddBuildingStrings("HaulingPoint", HaulingPointConfig.DisplayName, HaulingPointConfig.Description, HaulingPointConfig.Effect);
					Utils.AddPlan(new HashedString("Base"), "storage", "HaulingPoint", "StorageLocker");
				}
			}

			[HarmonyPatch(typeof(ProductInfoScreen))]
			[HarmonyPatch("SetMaterials")]
			public static class ProductInfoScreen_SetMaterials_Patch
			{
				public static void Postfix(BuildingDef def, ref ProductInfoScreen __instance)
				{
					if (def.name == "HaulingPoint")
					{
						__instance.materialSelectionPanel.gameObject.SetActive(false);
					}
				}
			}

			[HarmonyPatch(typeof(ResourceRemainingDisplayScreen))]
			[HarmonyPatch("GetString")]
			public static class ResourceRemainingDisplayScreen_Patch
			{
				public static void Postfix(string __result, Recipe ___currentRecipe)
				{
					if (___currentRecipe.Ingredients[0].amount == 1f && BuildTool.Instance.GetComponent<BuildToolHoverTextCard>().currentDef.name == "HaulingPoint")
					{
						__result = "无需资源";
					}
				}
			}

			[HarmonyPatch(typeof(BuildingDef))]
			[HarmonyPatch("Instantiate")]
			public static class BuildingDef_Instantiate_Patch
			{
				public static bool Prefix(Vector3 pos, Orientation orientation, IList<Tag> selected_elements, int layer, BuildingDef __instance, ref GameObject __result)
				{
					if (__instance.name != "HaulingPoint")
					{
						return true;
					}
					selected_elements[0] = TagManager.Create("Vacuum");
					__instance.Build(Grid.PosToCell(pos), orientation, null, selected_elements, 293.15f, false, GameClock.Instance.GetTime());
					return false;
				}
			}

			[HarmonyPatch(typeof(SingleSliderSideScreen), nameof(SingleSliderSideScreen.SetTarget))]
			public static class SingleSliderSideScreen_SetTarget_Patch
			{
				public static void Postfix(SingleSliderSideScreen __instance, GameObject new_target)
				{
					RectTransform contents = __instance.transform.Find("Contents") as RectTransform;
					if (contents == null)
					{
						return;
					}
					HaulingPoint haulingPoint = ((new_target != null) ? new_target.GetComponent<HaulingPoint>() : null);
					HaulingQuickState state = contents.GetComponent<HaulingQuickState>();
					LayoutElement layoutElement = contents.GetComponent<LayoutElement>();
					if (haulingPoint == null)
					{
						if (state != null && state.Row != null)
						{
							state.Row.gameObject.SetActive(false);
							if (layoutElement != null)
							{
								layoutElement.minHeight = state.BaseMinHeight;
								MarkLayoutDirty(contents);
							}
						}
						return;
					}
					if (state == null)
					{
						state = contents.gameObject.AddComponent<HaulingQuickState>();
						state.BaseMinHeight = ((layoutElement != null && layoutElement.minHeight >= 0f) ? layoutElement.minHeight : 100f);
					}
					if (state.Row == null)
					{
						state.Row = HaulingQuickButtons.Create(contents);
						if (state.Row == null)
						{
							return;
						}
					}
					state.Row.gameObject.SetActive(true);
					state.Row.Bind(haulingPoint, __instance);
					if (layoutElement != null)
					{
						float targetMinHeight = state.BaseMinHeight + HaulingQuickButtons.ExtraHeight;
						if (!Mathf.Approximately(layoutElement.minHeight, targetMinHeight))
						{
							layoutElement.minHeight = targetMinHeight;
							MarkLayoutDirty(contents);
						}
					}
					FixNumberInputDisplay(__instance);
				}

				private static void FixNumberInputDisplay(SingleSliderSideScreen screen)
				{
					List<SliderSet> sets = screen.sliderSets;
					if (sets == null || sets.Count == 0)
					{
						return;
					}
					SliderSet set = sets[0];
					if (set != null && set.valueSlider != null && set.numberInput != null)
					{
						// 原版 SliderSet.UpdateLabel 只保留一位小数，这里按 3 位小数原样显示真实容量
						set.numberInput.SetAmount(set.valueSlider.value);
					}
				}

				private static void MarkLayoutDirty(RectTransform rect)
				{
					LayoutRebuilder.MarkLayoutForRebuild(rect);
					RectTransform parent = rect.parent as RectTransform;
					if (parent != null)
					{
						LayoutRebuilder.MarkLayoutForRebuild(parent);
					}
				}
			}
		}
	}

	public sealed class HaulingQuickState : MonoBehaviour
	{
		public HaulingQuickButtons Row;

		public float BaseMinHeight = 100f;
	}

	public sealed class HaulingQuickButtons : MonoBehaviour
	{
		internal const float ExtraHeight = 26f;

		private const float ButtonWidth = 108f;

		private const float ButtonHeight = 22f;

		private const float ButtonSpacing = 4f;

		private const float ButtonRowHeight = 22f;

		private const float ButtonRowBottom = 2f;

		private const float ButtonFontSize = 13f;

		private HaulingPoint target;

		private SingleSliderSideScreen screen;

		public void Bind(HaulingPoint newTarget, SingleSliderSideScreen newScreen)
		{
			target = newTarget;
			screen = newScreen;
		}

		public void Apply(float value)
		{
			if (target == null)
			{
				return;
			}
			target.SetSliderValue(value, 0);
			if (screen == null || screen.sliderSets == null || screen.sliderSets.Count == 0)
			{
				return;
			}
			SliderSet set = screen.sliderSets[0];
			if (set == null)
			{
				return;
			}
			if (set.valueSlider != null)
			{
				set.valueSlider.value = value;
			}
			if (set.numberInput != null)
			{
				set.numberInput.SetAmount(value);
			}
		}

		public static HaulingQuickButtons Create(RectTransform contents)
		{
			ScreenPrefabs screenPrefabs = ScreenPrefabs.Instance;
			GameObject prefab = ((screenPrefabs != null && screenPrefabs.ConfirmDialogScreen != null) ? screenPrefabs.ConfirmDialogScreen.confirmButton : null);
			if (prefab == null)
			{
				Debug.LogWarning("[MoveThisHere_CN] 未找到 ConfirmDialogScreen.confirmButton 模板，跳过固定克数按钮。");
				return null;
			}
			GameObject rowObject = new GameObject("MoveThisHere_CN_QuickCapacityButtons", typeof(RectTransform));
			RectTransform rowRect = (RectTransform)rowObject.transform;
			rowRect.SetParent(contents, false);
			rowRect.anchorMin = new Vector2(0f, 0f);
			rowRect.anchorMax = new Vector2(1f, 0f);
			rowRect.pivot = new Vector2(0.5f, 0f);
			rowRect.anchoredPosition = new Vector2(0f, ButtonRowBottom);
			rowRect.sizeDelta = new Vector2(0f, ButtonRowHeight);
			rowRect.localScale = Vector3.one;
			HaulingQuickButtons buttons = rowObject.AddComponent<HaulingQuickButtons>();
			float offset = (ButtonWidth + ButtonSpacing) * 0.5f;
			buttons.CreateButton(prefab, rowRect, "0.039千克", 0f - offset, 0.039f);
			buttons.CreateButton(prefab, rowRect, "0.39千克", offset, 0.39f);
			return buttons;
		}

		private void CreateButton(GameObject prefab, RectTransform parent, string labelText, float xOffset, float capacity)
		{
			GameObject buttonObject = Util.KInstantiateUI(prefab, parent.gameObject, true);
			buttonObject.name = "QuickCapacity_" + labelText;
			RectTransform buttonRect = buttonObject.GetComponent<RectTransform>();
			buttonRect.anchorMin = new Vector2(0.5f, 0.5f);
			buttonRect.anchorMax = new Vector2(0.5f, 0.5f);
			buttonRect.pivot = new Vector2(0.5f, 0.5f);
			buttonRect.anchoredPosition = new Vector2(xOffset, 0f);
			buttonRect.sizeDelta = new Vector2(ButtonWidth, ButtonHeight);
			buttonRect.localScale = Vector3.one;
			LayoutElement layoutElement = buttonObject.GetComponent<LayoutElement>();
			if (layoutElement != null)
			{
				UnityEngine.Object.Destroy(layoutElement);
			}
			LocText label = buttonObject.GetComponentInChildren<LocText>();
			if (label != null)
			{
				label.key = "";
				label.SetText(labelText);
				label.fontSize = ButtonFontSize;
				label.alignment = TextAlignmentOptions.Center;
			}
			HaulingQuickClickHandler clickHandler = buttonObject.AddComponent<HaulingQuickClickHandler>();
			clickHandler.Buttons = this;
			clickHandler.Capacity = capacity;
		}
	}

	public sealed class HaulingQuickClickHandler : MonoBehaviour, IPointerClickHandler
	{
		public HaulingQuickButtons Buttons;

		public float Capacity;

		public void OnPointerClick(PointerEventData eventData)
		{
			if (eventData != null && eventData.button == PointerEventData.InputButton.Left && Buttons != null)
			{
				Buttons.Apply(Capacity);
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
				STRINGS.UI.FormatAsLink(name, buildingId)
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
			Debug.Log("Adding " + idBuilding + " to category " + category.ToString());
			foreach (PlanScreen.PlanInfo item in TUNING.BUILDINGS.PLANORDER)
			{
				if (item.category == category)
				{
					AddPlanToCategory(item, subcategory, idBuilding, addAfter);
					return;
				}
			}
			Debug.Log($"Unknown build menu category: {category}");
		}

		private static void AddPlanToCategory(PlanScreen.PlanInfo menu, string subcategory, string idBuilding, string addAfter = null)
		{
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
				Debug.Log("Could not find building " + subcategory + "/" + addAfter + " to add " + idBuilding + " after. Adding at the end !");
				buildingAndSubcategoryData.Add(new KeyValuePair<string, string>(idBuilding, subcategory));
			}
			else
			{
				buildingAndSubcategoryData.Insert(num + 1, new KeyValuePair<string, string>(idBuilding, subcategory));
			}
		}
	}
}
