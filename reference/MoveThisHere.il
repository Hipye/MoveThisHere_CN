Active code page: 65001
// IL code: MoveThisHere
.class private auto ansi '<Module>'
{
} // end of class <Module>

.class public auto ansi beforefieldinit MoveThisHere.HaulingPoint
	extends ['Assembly-CSharp-firstpass']KMonoBehaviour
	implements ['Assembly-CSharp-firstpass']ISim1000ms,
	           ['Assembly-CSharp']ISingleSliderControl,
	           ['Assembly-CSharp']ISliderControl
{
	// Nested Types
	.class nested private auto ansi sealed serializable beforefieldinit '<>c'
		extends [mscorlib]System.Object
	{
		.custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public static initonly class MoveThisHere.HaulingPoint/'<>c' '<>9'

		// Methods
		.method private hidebysig specialname rtspecialname static 
			void .cctor () cil managed 
		{
			// Method begins at RVA 0x30dd
			// Header size: 1
			// Code size: 11 (0xb)
			.maxstack 8

			IL_0000: newobj instance void MoveThisHere.HaulingPoint/'<>c'::.ctor()
			IL_0005: stsfld class MoveThisHere.HaulingPoint/'<>c' MoveThisHere.HaulingPoint/'<>c'::'<>9'
			IL_000a: ret
		} // end of method '<>c'::.cctor

		.method public hidebysig specialname rtspecialname 
			instance void .ctor () cil managed 
		{
			// Method begins at RVA 0x30e9
			// Header size: 1
			// Code size: 8 (0x8)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [mscorlib]System.Object::.ctor()
			IL_0006: nop
			IL_0007: ret
		} // end of method '<>c'::.ctor

		.method assembly hidebysig 
			instance void '<.cctor>b__35_0' (
				class MoveThisHere.HaulingPoint component,
				object data
			) cil managed 
		{
			// Method begins at RVA 0x30f2
			// Header size: 1
			// Code size: 10 (0xa)
			.maxstack 8

			IL_0000: nop
			IL_0001: ldarg.1
			IL_0002: ldarg.2
			IL_0003: callvirt instance void MoveThisHere.HaulingPoint::OnCopySettings(object)
			IL_0008: nop
			IL_0009: ret
		} // end of method '<>c'::'<.cctor>b__35_0'

		.method assembly hidebysig 
			instance void '<.cctor>b__35_1' (
				class MoveThisHere.HaulingPoint component,
				object data
			) cil managed 
		{
			// Method begins at RVA 0x30fd
			// Header size: 1
			// Code size: 10 (0xa)
			.maxstack 8

			IL_0000: nop
			IL_0001: ldarg.1
			IL_0002: ldarg.2
			IL_0003: callvirt instance void MoveThisHere.HaulingPoint::OnRefreshUserMenu(object)
			IL_0008: nop
			IL_0009: ret
		} // end of method '<>c'::'<.cctor>b__35_1'

	} // end of class <>c


	// Fields
	.field private class ['Assembly-CSharp']Storage 'storage'
	.custom instance void ['Assembly-CSharp-firstpass']MyCmpGet::.ctor() = (
		01 00 00 00
	)
	.field public bool allowManualPumpingStationFetching
	.custom instance void ['Assembly-CSharp-firstpass']KSerialization.Serialize::.ctor() = (
		01 00 00 00
	)
	.field private float32 userMaxCapacity
	.custom instance void ['Assembly-CSharp-firstpass']KSerialization.Serialize::.ctor() = (
		01 00 00 00
	)
	.field private bool willSelfDestruct
	.custom instance void ['Assembly-CSharp-firstpass']KSerialization.Serialize::.ctor() = (
		01 00 00 00
	)
	.field public bool willSpill
	.custom instance void ['Assembly-CSharp-firstpass']KSerialization.Serialize::.ctor() = (
		01 00 00 00
	)
	.field private valuetype ['Assembly-CSharp-firstpass']Tag[] forbidden_tags
	.field public float32 totalMaxCapacity
	.field family class MoveThisHere.FilteredStorageHaulingPoint filteredStorage
	.field public string choreTypeID
	.field private static initonly class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<class MoveThisHere.HaulingPoint> OnCopySettingsDelegate
	.field private static initonly class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<class MoveThisHere.HaulingPoint> OnRefreshUserMenuDelegate

	// Methods
	.method public final hidebysig specialname newslot virtual 
		instance string get_SliderTitleKey () cil managed 
	{
		// Method begins at RVA 0x2050
		// Header size: 1
		// Code size: 6 (0x6)
		.maxstack 8

		IL_0000: ldstr "Maximum Capacity"
		IL_0005: ret
	} // end of method HaulingPoint::get_SliderTitleKey

	.method public final hidebysig specialname newslot virtual 
		instance string get_SliderUnits () cil managed 
	{
		// Method begins at RVA 0x2057
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldc.i4.0
		IL_0001: call class ['Assembly-CSharp']LocString ['Assembly-CSharp']GameUtil::GetCurrentMassUnit(bool)
		IL_0006: call string ['Assembly-CSharp']LocString::op_Implicit(class ['Assembly-CSharp']LocString)
		IL_000b: ret
	} // end of method HaulingPoint::get_SliderUnits

	.method public final hidebysig newslot virtual 
		instance float32 GetSliderMax (
			int32 index
		) cil managed 
	{
		// Method begins at RVA 0x2064
		// Header size: 12
		// Code size: 12 (0xc)
		.maxstack 1
		.locals init (
			[0] float32
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldfld float32 MoveThisHere.HaulingPoint::totalMaxCapacity
		IL_0007: stloc.0
		IL_0008: br.s IL_000a

		IL_000a: ldloc.0
		IL_000b: ret
	} // end of method HaulingPoint::GetSliderMax

	.method public final hidebysig newslot virtual 
		instance float32 GetSliderMin (
			int32 index
		) cil managed 
	{
		// Method begins at RVA 0x207c
		// Header size: 12
		// Code size: 11 (0xb)
		.maxstack 1
		.locals init (
			[0] float32
		)

		IL_0000: nop
		IL_0001: ldc.r4 0.0
		IL_0006: stloc.0
		IL_0007: br.s IL_0009

		IL_0009: ldloc.0
		IL_000a: ret
	} // end of method HaulingPoint::GetSliderMin

	.method public final hidebysig newslot virtual 
		instance float32 GetSliderValue (
			int32 index
		) cil managed 
	{
		// Method begins at RVA 0x2094
		// Header size: 12
		// Code size: 12 (0xc)
		.maxstack 1
		.locals init (
			[0] float32
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldfld float32 MoveThisHere.HaulingPoint::userMaxCapacity
		IL_0007: stloc.0
		IL_0008: br.s IL_000a

		IL_000a: ldloc.0
		IL_000b: ret
	} // end of method HaulingPoint::GetSliderValue

	.method public final hidebysig newslot virtual 
		instance string GetSliderTooltip (
			int32 index
		) cil managed 
	{
		// Method begins at RVA 0x20ac
		// Header size: 12
		// Code size: 11 (0xb)
		.maxstack 1
		.locals init (
			[0] string
		)

		IL_0000: nop
		IL_0001: ldstr "Maximum mass to bring to this Hauling Point"
		IL_0006: stloc.0
		IL_0007: br.s IL_0009

		IL_0009: ldloc.0
		IL_000a: ret
	} // end of method HaulingPoint::GetSliderTooltip

	.method public final hidebysig newslot virtual 
		instance string GetSliderTooltipKey (
			int32 index
		) cil managed 
	{
		// Method begins at RVA 0x20c4
		// Header size: 12
		// Code size: 11 (0xb)
		.maxstack 1
		.locals init (
			[0] string
		)

		IL_0000: nop
		IL_0001: ldstr ""
		IL_0006: stloc.0
		IL_0007: br.s IL_0009

		IL_0009: ldloc.0
		IL_000a: ret
	} // end of method HaulingPoint::GetSliderTooltipKey

	.method public final hidebysig newslot virtual 
		instance void SetSliderValue (
			float32 'value',
			int32 index
		) cil managed 
	{
		// Method begins at RVA 0x20dc
		// Header size: 12
		// Code size: 84 (0x54)
		.maxstack 2
		.locals init (
			[0] bool,
			[1] bool
		)

		IL_0000: nop
		IL_0001: ldarg.1
		IL_0002: ldarg.0
		IL_0003: ldfld float32 MoveThisHere.HaulingPoint::userMaxCapacity
		IL_0008: ceq
		IL_000a: ldc.i4.0
		IL_000b: ceq
		IL_000d: stloc.0
		IL_000e: ldloc.0
		IL_000f: brfalse.s IL_0053

		IL_0011: nop
		IL_0012: ldarg.1
		IL_0013: ldc.r4 100
		IL_0018: cgt
		IL_001a: stloc.1
		IL_001b: ldloc.1
		IL_001c: brfalse.s IL_0033

		IL_001e: nop
		IL_001f: ldarg.1
		IL_0020: call valuetype [mscorlib]System.Decimal [mscorlib]System.Decimal::op_Explicit(float32)
		IL_0025: call valuetype [mscorlib]System.Decimal [mscorlib]System.Math::Round(valuetype [mscorlib]System.Decimal)
		IL_002a: call float32 [mscorlib]System.Decimal::op_Explicit(valuetype [mscorlib]System.Decimal)
		IL_002f: conv.r4
		IL_0030: starg.s 'value'
		IL_0032: nop

		IL_0033: ldarg.0
		IL_0034: ldfld class ['Assembly-CSharp']Storage MoveThisHere.HaulingPoint::'storage'
		IL_0039: ldarg.1
		IL_003a: stfld float32 ['Assembly-CSharp']Storage::capacityKg
		IL_003f: ldarg.0
		IL_0040: ldarg.1
		IL_0041: stfld float32 MoveThisHere.HaulingPoint::userMaxCapacity
		IL_0046: ldarg.0
		IL_0047: ldfld class MoveThisHere.FilteredStorageHaulingPoint MoveThisHere.HaulingPoint::filteredStorage
		IL_004c: callvirt instance void MoveThisHere.FilteredStorageHaulingPoint::FilterChanged()
		IL_0051: nop
		IL_0052: nop

		IL_0053: ret
	} // end of method HaulingPoint::SetSliderValue

	.method public final hidebysig newslot virtual 
		instance int32 SliderDecimalPlaces (
			int32 index
		) cil managed 
	{
		// Method begins at RVA 0x213c
		// Header size: 12
		// Code size: 7 (0x7)
		.maxstack 1
		.locals init (
			[0] int32
		)

		IL_0000: nop
		IL_0001: ldc.i4.3
		IL_0002: stloc.0
		IL_0003: br.s IL_0005

		IL_0005: ldloc.0
		IL_0006: ret
	} // end of method HaulingPoint::SliderDecimalPlaces

	.method public hidebysig specialname 
		instance float32 get_AmountStored () cil managed 
	{
		// Method begins at RVA 0x214f
		// Header size: 1
		// Code size: 12 (0xc)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldfld class ['Assembly-CSharp']Storage MoveThisHere.HaulingPoint::'storage'
		IL_0006: callvirt instance float32 ['Assembly-CSharp']Storage::MassStored()
		IL_000b: ret
	} // end of method HaulingPoint::get_AmountStored

	.method family hidebysig virtual 
		instance void OnPrefabInit () cil managed 
	{
		// Method begins at RVA 0x215c
		// Header size: 1
		// Code size: 10 (0xa)
		.maxstack 8

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldc.i4.0
		IL_0003: call instance void MoveThisHere.HaulingPoint::Initialize(bool)
		IL_0008: nop
		IL_0009: ret
	} // end of method HaulingPoint::OnPrefabInit

	.method family hidebysig 
		instance void Initialize (
			bool use_logic_meter
		) cil managed 
	{
		// Method begins at RVA 0x2168
		// Header size: 12
		// Code size: 126 (0x7e)
		.maxstack 6
		.locals init (
			[0] class ['Assembly-CSharp']ChoreType
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: call instance void ['Assembly-CSharp-firstpass']KMonoBehaviour::OnPrefabInit()
		IL_0007: nop
		IL_0008: call class ['Assembly-CSharp']Db ['Assembly-CSharp']Db::Get()
		IL_000d: ldfld class ['Assembly-CSharp']Database.ChoreTypes ['Assembly-CSharp']Db::ChoreTypes
		IL_0012: ldarg.0
		IL_0013: ldfld string MoveThisHere.HaulingPoint::choreTypeID
		IL_0018: callvirt instance !0 class ['Assembly-CSharp-firstpass']ResourceSet`1<class ['Assembly-CSharp']ChoreType>::Get(string)
		IL_001d: stloc.0
		IL_001e: ldarg.0
		IL_001f: ldarg.0
		IL_0020: ldfld bool MoveThisHere.HaulingPoint::allowManualPumpingStationFetching
		IL_0025: brtrue.s IL_003b

		IL_0027: ldc.i4.1
		IL_0028: newarr ['Assembly-CSharp-firstpass']Tag
		IL_002d: dup
		IL_002e: ldc.i4.0
		IL_002f: ldsfld valuetype ['Assembly-CSharp-firstpass']Tag ['Assembly-CSharp']GameTags::LiquidSource
		IL_0034: stelem ['Assembly-CSharp-firstpass']Tag
		IL_0039: br.s IL_0041

		IL_003b: ldc.i4.0
		IL_003c: newarr ['Assembly-CSharp-firstpass']Tag

		IL_0041: stfld valuetype ['Assembly-CSharp-firstpass']Tag[] MoveThisHere.HaulingPoint::forbidden_tags
		IL_0046: ldarg.0
		IL_0047: ldarg.0
		IL_0048: ldarg.0
		IL_0049: ldfld valuetype ['Assembly-CSharp-firstpass']Tag[] MoveThisHere.HaulingPoint::forbidden_tags
		IL_004e: ldnull
		IL_004f: ldarg.1
		IL_0050: ldloc.0
		IL_0051: newobj instance void MoveThisHere.FilteredStorageHaulingPoint::.ctor(class ['Assembly-CSharp-firstpass']KMonoBehaviour, valuetype ['Assembly-CSharp-firstpass']Tag[], class ['Assembly-CSharp']IUserControlledCapacity, bool, class ['Assembly-CSharp']ChoreType)
		IL_0056: stfld class MoveThisHere.FilteredStorageHaulingPoint MoveThisHere.HaulingPoint::filteredStorage
		IL_005b: ldarg.0
		IL_005c: ldc.i4 -905833192 // 0xca021518
		IL_0061: ldsfld class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<class MoveThisHere.HaulingPoint> MoveThisHere.HaulingPoint::OnCopySettingsDelegate
		IL_0066: call instance int32 ['Assembly-CSharp-firstpass']KMonoBehaviour::Subscribe<class MoveThisHere.HaulingPoint>(int32, class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<!!0>)
		IL_006b: pop
		IL_006c: ldarg.0
		IL_006d: ldc.i4 493375141
		IL_0072: ldsfld class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<class MoveThisHere.HaulingPoint> MoveThisHere.HaulingPoint::OnRefreshUserMenuDelegate
		IL_0077: call instance int32 ['Assembly-CSharp-firstpass']KMonoBehaviour::Subscribe<class MoveThisHere.HaulingPoint>(int32, class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<!!0>)
		IL_007c: pop
		IL_007d: ret
	} // end of method HaulingPoint::Initialize

	.method family hidebysig virtual 
		instance void OnSpawn () cil managed 
	{
		// Method begins at RVA 0x21f4
		// Header size: 12
		// Code size: 131 (0x83)
		.maxstack 5
		.locals init (
			[0] bool
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: call instance void ['Assembly-CSharp-firstpass']KMonoBehaviour::OnSpawn()
		IL_0007: nop
		IL_0008: ldarg.0
		IL_0009: ldfld float32 MoveThisHere.HaulingPoint::userMaxCapacity
		IL_000e: ldarg.0
		IL_000f: ldfld float32 MoveThisHere.HaulingPoint::totalMaxCapacity
		IL_0014: clt.un
		IL_0016: ldc.i4.0
		IL_0017: ceq
		IL_0019: stloc.0
		IL_001a: ldloc.0
		IL_001b: brfalse.s IL_002b

		IL_001d: nop
		IL_001e: ldarg.0
		IL_001f: ldarg.0
		IL_0020: ldfld float32 MoveThisHere.HaulingPoint::totalMaxCapacity
		IL_0025: stfld float32 MoveThisHere.HaulingPoint::userMaxCapacity
		IL_002a: nop

		IL_002b: ldarg.0
		IL_002c: ldfld class ['Assembly-CSharp']Storage MoveThisHere.HaulingPoint::'storage'
		IL_0031: ldarg.0
		IL_0032: ldfld float32 MoveThisHere.HaulingPoint::userMaxCapacity
		IL_0037: stfld float32 ['Assembly-CSharp']Storage::capacityKg
		IL_003c: ldarg.0
		IL_003d: ldarg.0
		IL_003e: ldfld bool MoveThisHere.HaulingPoint::allowManualPumpingStationFetching
		IL_0043: brtrue.s IL_0059

		IL_0045: ldc.i4.1
		IL_0046: newarr ['Assembly-CSharp-firstpass']Tag
		IL_004b: dup
		IL_004c: ldc.i4.0
		IL_004d: ldsfld valuetype ['Assembly-CSharp-firstpass']Tag ['Assembly-CSharp']GameTags::LiquidSource
		IL_0052: stelem ['Assembly-CSharp-firstpass']Tag
		IL_0057: br.s IL_005f

		IL_0059: ldc.i4.0
		IL_005a: newarr ['Assembly-CSharp-firstpass']Tag

		IL_005f: stfld valuetype ['Assembly-CSharp-firstpass']Tag[] MoveThisHere.HaulingPoint::forbidden_tags
		IL_0064: ldarg.0
		IL_0065: ldfld class MoveThisHere.FilteredStorageHaulingPoint MoveThisHere.HaulingPoint::filteredStorage
		IL_006a: ldarg.0
		IL_006b: ldfld valuetype ['Assembly-CSharp-firstpass']Tag[] MoveThisHere.HaulingPoint::forbidden_tags
		IL_0070: callvirt instance void MoveThisHere.FilteredStorageHaulingPoint::SetForbiddenTags(valuetype ['Assembly-CSharp-firstpass']Tag[])
		IL_0075: nop
		IL_0076: ldarg.0
		IL_0077: ldfld class MoveThisHere.FilteredStorageHaulingPoint MoveThisHere.HaulingPoint::filteredStorage
		IL_007c: callvirt instance void MoveThisHere.FilteredStorageHaulingPoint::FilterChanged()
		IL_0081: nop
		IL_0082: ret
	} // end of method HaulingPoint::OnSpawn

	.method private hidebysig 
		instance void OnChangeAllowManualPumpingStationFetching () cil managed 
	{
		// Method begins at RVA 0x2284
		// Header size: 12
		// Code size: 87 (0x57)
		.maxstack 5

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldarg.0
		IL_0003: ldfld bool MoveThisHere.HaulingPoint::allowManualPumpingStationFetching
		IL_0008: ldc.i4.0
		IL_0009: ceq
		IL_000b: stfld bool MoveThisHere.HaulingPoint::allowManualPumpingStationFetching
		IL_0010: ldarg.0
		IL_0011: ldarg.0
		IL_0012: ldfld bool MoveThisHere.HaulingPoint::allowManualPumpingStationFetching
		IL_0017: brtrue.s IL_002d

		IL_0019: ldc.i4.1
		IL_001a: newarr ['Assembly-CSharp-firstpass']Tag
		IL_001f: dup
		IL_0020: ldc.i4.0
		IL_0021: ldsfld valuetype ['Assembly-CSharp-firstpass']Tag ['Assembly-CSharp']GameTags::LiquidSource
		IL_0026: stelem ['Assembly-CSharp-firstpass']Tag
		IL_002b: br.s IL_0033

		IL_002d: ldc.i4.0
		IL_002e: newarr ['Assembly-CSharp-firstpass']Tag

		IL_0033: stfld valuetype ['Assembly-CSharp-firstpass']Tag[] MoveThisHere.HaulingPoint::forbidden_tags
		IL_0038: ldarg.0
		IL_0039: ldfld class MoveThisHere.FilteredStorageHaulingPoint MoveThisHere.HaulingPoint::filteredStorage
		IL_003e: ldarg.0
		IL_003f: ldfld valuetype ['Assembly-CSharp-firstpass']Tag[] MoveThisHere.HaulingPoint::forbidden_tags
		IL_0044: callvirt instance void MoveThisHere.FilteredStorageHaulingPoint::SetForbiddenTags(valuetype ['Assembly-CSharp-firstpass']Tag[])
		IL_0049: nop
		IL_004a: ldarg.0
		IL_004b: ldfld class MoveThisHere.FilteredStorageHaulingPoint MoveThisHere.HaulingPoint::filteredStorage
		IL_0050: callvirt instance void MoveThisHere.FilteredStorageHaulingPoint::FilterChanged()
		IL_0055: nop
		IL_0056: ret
	} // end of method HaulingPoint::OnChangeAllowManualPumpingStationFetching

	.method private hidebysig 
		instance void OnChangeWillSpill () cil managed 
	{
		// Method begins at RVA 0x22e7
		// Header size: 1
		// Code size: 17 (0x11)
		.maxstack 8

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldarg.0
		IL_0003: ldfld bool MoveThisHere.HaulingPoint::willSpill
		IL_0008: ldc.i4.0
		IL_0009: ceq
		IL_000b: stfld bool MoveThisHere.HaulingPoint::willSpill
		IL_0010: ret
	} // end of method HaulingPoint::OnChangeWillSpill

	.method private hidebysig 
		instance void ToggleWillSelfDestruct () cil managed 
	{
		// Method begins at RVA 0x22f9
		// Header size: 1
		// Code size: 17 (0x11)
		.maxstack 8

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldarg.0
		IL_0003: ldfld bool MoveThisHere.HaulingPoint::willSelfDestruct
		IL_0008: ldc.i4.0
		IL_0009: ceq
		IL_000b: stfld bool MoveThisHere.HaulingPoint::willSelfDestruct
		IL_0010: ret
	} // end of method HaulingPoint::ToggleWillSelfDestruct

	.method family hidebysig virtual 
		instance void OnCleanUp () cil managed 
	{
		// Method begins at RVA 0x230b
		// Header size: 1
		// Code size: 14 (0xe)
		.maxstack 8

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldfld class MoveThisHere.FilteredStorageHaulingPoint MoveThisHere.HaulingPoint::filteredStorage
		IL_0007: callvirt instance void MoveThisHere.FilteredStorageHaulingPoint::CleanUp()
		IL_000c: nop
		IL_000d: ret
	} // end of method HaulingPoint::OnCleanUp

	.method private hidebysig 
		instance void OnCopySettings (
			object data
		) cil managed 
	{
		// Method begins at RVA 0x231c
		// Header size: 12
		// Code size: 189 (0xbd)
		.maxstack 5
		.locals init (
			[0] class [UnityEngine.CoreModule]UnityEngine.GameObject,
			[1] bool,
			[2] class MoveThisHere.HaulingPoint,
			[3] bool
		)

		IL_0000: nop
		IL_0001: ldarg.1
		IL_0002: castclass [UnityEngine.CoreModule]UnityEngine.GameObject
		IL_0007: stloc.0
		IL_0008: ldloc.0
		IL_0009: ldnull
		IL_000a: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_000f: ldc.i4.0
		IL_0010: ceq
		IL_0012: stloc.1
		IL_0013: ldloc.1
		IL_0014: brfalse IL_00bc

		IL_0019: nop
		IL_001a: ldloc.0
		IL_001b: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class MoveThisHere.HaulingPoint>()
		IL_0020: stloc.2
		IL_0021: ldloc.2
		IL_0022: ldnull
		IL_0023: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_0028: ldc.i4.0
		IL_0029: ceq
		IL_002b: stloc.3
		IL_002c: ldloc.3
		IL_002d: brfalse IL_00bb

		IL_0032: nop
		IL_0033: ldarg.0
		IL_0034: ldloc.2
		IL_0035: ldfld float32 MoveThisHere.HaulingPoint::userMaxCapacity
		IL_003a: stfld float32 MoveThisHere.HaulingPoint::userMaxCapacity
		IL_003f: ldarg.0
		IL_0040: ldfld class ['Assembly-CSharp']Storage MoveThisHere.HaulingPoint::'storage'
		IL_0045: ldarg.0
		IL_0046: ldfld float32 MoveThisHere.HaulingPoint::userMaxCapacity
		IL_004b: stfld float32 ['Assembly-CSharp']Storage::capacityKg
		IL_0050: ldarg.0
		IL_0051: ldloc.2
		IL_0052: ldfld bool MoveThisHere.HaulingPoint::willSelfDestruct
		IL_0057: stfld bool MoveThisHere.HaulingPoint::willSelfDestruct
		IL_005c: ldarg.0
		IL_005d: ldloc.2
		IL_005e: ldfld bool MoveThisHere.HaulingPoint::willSpill
		IL_0063: stfld bool MoveThisHere.HaulingPoint::willSpill
		IL_0068: ldarg.0
		IL_0069: ldloc.2
		IL_006a: ldfld bool MoveThisHere.HaulingPoint::allowManualPumpingStationFetching
		IL_006f: stfld bool MoveThisHere.HaulingPoint::allowManualPumpingStationFetching
		IL_0074: ldarg.0
		IL_0075: ldarg.0
		IL_0076: ldfld bool MoveThisHere.HaulingPoint::allowManualPumpingStationFetching
		IL_007b: brtrue.s IL_0091

		IL_007d: ldc.i4.1
		IL_007e: newarr ['Assembly-CSharp-firstpass']Tag
		IL_0083: dup
		IL_0084: ldc.i4.0
		IL_0085: ldsfld valuetype ['Assembly-CSharp-firstpass']Tag ['Assembly-CSharp']GameTags::LiquidSource
		IL_008a: stelem ['Assembly-CSharp-firstpass']Tag
		IL_008f: br.s IL_0097

		IL_0091: ldc.i4.0
		IL_0092: newarr ['Assembly-CSharp-firstpass']Tag

		IL_0097: stfld valuetype ['Assembly-CSharp-firstpass']Tag[] MoveThisHere.HaulingPoint::forbidden_tags
		IL_009c: ldarg.0
		IL_009d: ldfld class MoveThisHere.FilteredStorageHaulingPoint MoveThisHere.HaulingPoint::filteredStorage
		IL_00a2: ldarg.0
		IL_00a3: ldfld valuetype ['Assembly-CSharp-firstpass']Tag[] MoveThisHere.HaulingPoint::forbidden_tags
		IL_00a8: callvirt instance void MoveThisHere.FilteredStorageHaulingPoint::SetForbiddenTags(valuetype ['Assembly-CSharp-firstpass']Tag[])
		IL_00ad: nop
		IL_00ae: ldarg.0
		IL_00af: ldfld class MoveThisHere.FilteredStorageHaulingPoint MoveThisHere.HaulingPoint::filteredStorage
		IL_00b4: callvirt instance void MoveThisHere.FilteredStorageHaulingPoint::FilterChanged()
		IL_00b9: nop
		IL_00ba: nop

		IL_00bb: nop

		IL_00bc: ret
	} // end of method HaulingPoint::OnCopySettings

	.method private hidebysig 
		instance void OnRefreshUserMenu (
			object data
		) cil managed 
	{
		// Method begins at RVA 0x23e8
		// Header size: 12
		// Code size: 385 (0x181)
		.maxstack 9
		.locals init (
			[0] class ['Assembly-CSharp']KIconButtonMenu/ButtonInfo,
			[1] class ['Assembly-CSharp']KIconButtonMenu/ButtonInfo,
			[2] class ['Assembly-CSharp']KIconButtonMenu/ButtonInfo
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldfld bool MoveThisHere.HaulingPoint::allowManualPumpingStationFetching
		IL_0007: brtrue.s IL_003e

		IL_0009: ldstr "action_bottler_delivery"
		IL_000e: ldsfld class ['Assembly-CSharp']LocString ['Assembly-CSharp']STRINGS.UI/USERMENUACTIONS/MANUAL_PUMP_DELIVERY/ALLOWED::NAME
		IL_0013: call string ['Assembly-CSharp']LocString::op_Implicit(class ['Assembly-CSharp']LocString)
		IL_0018: ldarg.0
		IL_0019: ldftn instance void MoveThisHere.HaulingPoint::OnChangeAllowManualPumpingStationFetching()
		IL_001f: newobj instance void [mscorlib]System.Action::.ctor(object, native int)
		IL_0024: ldc.i4 278
		IL_0029: ldnull
		IL_002a: ldnull
		IL_002b: ldnull
		IL_002c: ldsfld class ['Assembly-CSharp']LocString ['Assembly-CSharp']STRINGS.UI/USERMENUACTIONS/MANUAL_PUMP_DELIVERY/ALLOWED::TOOLTIP
		IL_0031: call string ['Assembly-CSharp']LocString::op_Implicit(class ['Assembly-CSharp']LocString)
		IL_0036: ldc.i4.1
		IL_0037: newobj instance void ['Assembly-CSharp']KIconButtonMenu/ButtonInfo::.ctor(string, string, class [mscorlib]System.Action, valuetype ['Assembly-CSharp-firstpass']Action, class [mscorlib]System.Action`1<class [UnityEngine.CoreModule]UnityEngine.GameObject>, class [mscorlib]System.Action`1<class ['Assembly-CSharp']KIconButtonMenu/ButtonInfo>, class [UnityEngine.CoreModule]UnityEngine.Texture, string, bool)
		IL_003c: br.s IL_0071

		IL_003e: ldstr "action_bottler_delivery"
		IL_0043: ldsfld class ['Assembly-CSharp']LocString ['Assembly-CSharp']STRINGS.UI/USERMENUACTIONS/MANUAL_PUMP_DELIVERY/DENIED::NAME
		IL_0048: call string ['Assembly-CSharp']LocString::op_Implicit(class ['Assembly-CSharp']LocString)
		IL_004d: ldarg.0
		IL_004e: ldftn instance void MoveThisHere.HaulingPoint::OnChangeAllowManualPumpingStationFetching()
		IL_0054: newobj instance void [mscorlib]System.Action::.ctor(object, native int)
		IL_0059: ldc.i4 278
		IL_005e: ldnull
		IL_005f: ldnull
		IL_0060: ldnull
		IL_0061: ldsfld class ['Assembly-CSharp']LocString ['Assembly-CSharp']STRINGS.UI/USERMENUACTIONS/MANUAL_PUMP_DELIVERY/DENIED::TOOLTIP
		IL_0066: call string ['Assembly-CSharp']LocString::op_Implicit(class ['Assembly-CSharp']LocString)
		IL_006b: ldc.i4.1
		IL_006c: newobj instance void ['Assembly-CSharp']KIconButtonMenu/ButtonInfo::.ctor(string, string, class [mscorlib]System.Action, valuetype ['Assembly-CSharp-firstpass']Action, class [mscorlib]System.Action`1<class [UnityEngine.CoreModule]UnityEngine.GameObject>, class [mscorlib]System.Action`1<class ['Assembly-CSharp']KIconButtonMenu/ButtonInfo>, class [UnityEngine.CoreModule]UnityEngine.Texture, string, bool)

		IL_0071: stloc.0
		IL_0072: call class ['Assembly-CSharp']Game ['Assembly-CSharp']Game::get_Instance()
		IL_0077: ldfld class ['Assembly-CSharp']UserMenu ['Assembly-CSharp']Game::userMenu
		IL_007c: ldarg.0
		IL_007d: call instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_0082: ldloc.0
		IL_0083: ldc.r4 0.4
		IL_0088: callvirt instance void ['Assembly-CSharp']UserMenu::AddButton(class [UnityEngine.CoreModule]UnityEngine.GameObject, class ['Assembly-CSharp']KIconButtonMenu/ButtonInfo, float32)
		IL_008d: nop
		IL_008e: ldarg.0
		IL_008f: ldfld bool MoveThisHere.HaulingPoint::willSelfDestruct
		IL_0094: brtrue.s IL_00c1

		IL_0096: ldstr "action_empty_contents"
		IL_009b: ldstr "Enable Auto-Drop"
		IL_00a0: ldarg.0
		IL_00a1: ldftn instance void MoveThisHere.HaulingPoint::ToggleWillSelfDestruct()
		IL_00a7: newobj instance void [mscorlib]System.Action::.ctor(object, native int)
		IL_00ac: ldc.i4 278
		IL_00b1: ldnull
		IL_00b2: ldnull
		IL_00b3: ldnull
		IL_00b4: ldstr "When enabled, automatically remove hauling point and drop items when storage is full"
		IL_00b9: ldc.i4.1
		IL_00ba: newobj instance void ['Assembly-CSharp']KIconButtonMenu/ButtonInfo::.ctor(string, string, class [mscorlib]System.Action, valuetype ['Assembly-CSharp-firstpass']Action, class [mscorlib]System.Action`1<class [UnityEngine.CoreModule]UnityEngine.GameObject>, class [mscorlib]System.Action`1<class ['Assembly-CSharp']KIconButtonMenu/ButtonInfo>, class [UnityEngine.CoreModule]UnityEngine.Texture, string, bool)
		IL_00bf: br.s IL_00ea

		IL_00c1: ldstr "action_empty_contents"
		IL_00c6: ldstr "Disable Auto-Drop"
		IL_00cb: ldarg.0
		IL_00cc: ldftn instance void MoveThisHere.HaulingPoint::ToggleWillSelfDestruct()
		IL_00d2: newobj instance void [mscorlib]System.Action::.ctor(object, native int)
		IL_00d7: ldc.i4 278
		IL_00dc: ldnull
		IL_00dd: ldnull
		IL_00de: ldnull
		IL_00df: ldstr "Cancel automatic emptying when full"
		IL_00e4: ldc.i4.1
		IL_00e5: newobj instance void ['Assembly-CSharp']KIconButtonMenu/ButtonInfo::.ctor(string, string, class [mscorlib]System.Action, valuetype ['Assembly-CSharp-firstpass']Action, class [mscorlib]System.Action`1<class [UnityEngine.CoreModule]UnityEngine.GameObject>, class [mscorlib]System.Action`1<class ['Assembly-CSharp']KIconButtonMenu/ButtonInfo>, class [UnityEngine.CoreModule]UnityEngine.Texture, string, bool)

		IL_00ea: stloc.1
		IL_00eb: call class ['Assembly-CSharp']Game ['Assembly-CSharp']Game::get_Instance()
		IL_00f0: ldfld class ['Assembly-CSharp']UserMenu ['Assembly-CSharp']Game::userMenu
		IL_00f5: ldarg.0
		IL_00f6: call instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_00fb: ldloc.1
		IL_00fc: ldc.r4 1
		IL_0101: callvirt instance void ['Assembly-CSharp']UserMenu::AddButton(class [UnityEngine.CoreModule]UnityEngine.GameObject, class ['Assembly-CSharp']KIconButtonMenu/ButtonInfo, float32)
		IL_0106: nop
		IL_0107: ldarg.0
		IL_0108: ldfld bool MoveThisHere.HaulingPoint::willSpill
		IL_010d: brtrue.s IL_013a

		IL_010f: ldstr "action_bottler_delivery"
		IL_0114: ldstr "Enable Auto-Spill"
		IL_0119: ldarg.0
		IL_011a: ldftn instance void MoveThisHere.HaulingPoint::OnChangeWillSpill()
		IL_0120: newobj instance void [mscorlib]System.Action::.ctor(object, native int)
		IL_0125: ldc.i4 278
		IL_012a: ldnull
		IL_012b: ldnull
		IL_012c: ldnull
		IL_012d: ldstr "When enabled, automatically spill liquids and gasses instead of dropping bottles when hauling point is removed"
		IL_0132: ldc.i4.1
		IL_0133: newobj instance void ['Assembly-CSharp']KIconButtonMenu/ButtonInfo::.ctor(string, string, class [mscorlib]System.Action, valuetype ['Assembly-CSharp-firstpass']Action, class [mscorlib]System.Action`1<class [UnityEngine.CoreModule]UnityEngine.GameObject>, class [mscorlib]System.Action`1<class ['Assembly-CSharp']KIconButtonMenu/ButtonInfo>, class [UnityEngine.CoreModule]UnityEngine.Texture, string, bool)
		IL_0138: br.s IL_0163

		IL_013a: ldstr "action_bottler_delivery"
		IL_013f: ldstr "Disable Auto-Spill"
		IL_0144: ldarg.0
		IL_0145: ldftn instance void MoveThisHere.HaulingPoint::OnChangeWillSpill()
		IL_014b: newobj instance void [mscorlib]System.Action::.ctor(object, native int)
		IL_0150: ldc.i4 278
		IL_0155: ldnull
		IL_0156: ldnull
		IL_0157: ldnull
		IL_0158: ldstr "Drop bottles of liquids and gasses rather than spilling into the world"
		IL_015d: ldc.i4.1
		IL_015e: newobj instance void ['Assembly-CSharp']KIconButtonMenu/ButtonInfo::.ctor(string, string, class [mscorlib]System.Action, valuetype ['Assembly-CSharp-firstpass']Action, class [mscorlib]System.Action`1<class [UnityEngine.CoreModule]UnityEngine.GameObject>, class [mscorlib]System.Action`1<class ['Assembly-CSharp']KIconButtonMenu/ButtonInfo>, class [UnityEngine.CoreModule]UnityEngine.Texture, string, bool)

		IL_0163: stloc.2
		IL_0164: call class ['Assembly-CSharp']Game ['Assembly-CSharp']Game::get_Instance()
		IL_0169: ldfld class ['Assembly-CSharp']UserMenu ['Assembly-CSharp']Game::userMenu
		IL_016e: ldarg.0
		IL_016f: call instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_0174: ldloc.2
		IL_0175: ldc.r4 1
		IL_017a: callvirt instance void ['Assembly-CSharp']UserMenu::AddButton(class [UnityEngine.CoreModule]UnityEngine.GameObject, class ['Assembly-CSharp']KIconButtonMenu/ButtonInfo, float32)
		IL_017f: nop
		IL_0180: ret
	} // end of method HaulingPoint::OnRefreshUserMenu

	.method public final hidebysig newslot virtual 
		instance void Sim1000ms (
			float32 dt
		) cil managed 
	{
		// Method begins at RVA 0x2578
		// Header size: 12
		// Code size: 60 (0x3c)
		.maxstack 2
		.locals init (
			[0] bool,
			[1] bool
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldfld bool MoveThisHere.HaulingPoint::willSelfDestruct
		IL_0007: stloc.0
		IL_0008: ldloc.0
		IL_0009: brfalse.s IL_003b

		IL_000b: nop
		IL_000c: ldarg.0
		IL_000d: call instance float32 MoveThisHere.HaulingPoint::get_AmountStored()
		IL_0012: ldarg.0
		IL_0013: ldfld float32 MoveThisHere.HaulingPoint::userMaxCapacity
		IL_0018: div
		IL_0019: conv.r8
		IL_001a: ldc.r8 0.99
		IL_0023: clt.un
		IL_0025: ldc.i4.0
		IL_0026: ceq
		IL_0028: stloc.1
		IL_0029: ldloc.1
		IL_002a: brfalse.s IL_003a

		IL_002c: nop
		IL_002d: ldarg.0
		IL_002e: call instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponentInParent<class MoveThisHere.DeconstructableHaulingPoint>()
		IL_0033: callvirt instance void MoveThisHere.DeconstructableHaulingPoint::OnDeconstruct()
		IL_0038: nop
		IL_0039: nop

		IL_003a: nop

		IL_003b: ret
	} // end of method HaulingPoint::Sim1000ms

	.method public hidebysig specialname rtspecialname 
		instance void .ctor () cil managed 
	{
		// Method begins at RVA 0x25c0
		// Header size: 1
		// Code size: 59 (0x3b)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: ldc.r4 (00 00 80 7F)
		IL_0006: stfld float32 MoveThisHere.HaulingPoint::userMaxCapacity
		IL_000b: ldarg.0
		IL_000c: ldc.i4.0
		IL_000d: stfld bool MoveThisHere.HaulingPoint::willSelfDestruct
		IL_0012: ldarg.0
		IL_0013: ldc.i4.0
		IL_0014: stfld bool MoveThisHere.HaulingPoint::willSpill
		IL_0019: ldarg.0
		IL_001a: call class ['Assembly-CSharp']Db ['Assembly-CSharp']Db::Get()
		IL_001f: ldfld class ['Assembly-CSharp']Database.ChoreTypes ['Assembly-CSharp']Db::ChoreTypes
		IL_0024: ldfld class ['Assembly-CSharp']ChoreType ['Assembly-CSharp']Database.ChoreTypes::StorageFetch
		IL_0029: ldfld string ['Assembly-CSharp-firstpass']Resource::Id
		IL_002e: stfld string MoveThisHere.HaulingPoint::choreTypeID
		IL_0033: ldarg.0
		IL_0034: call instance void ['Assembly-CSharp-firstpass']KMonoBehaviour::.ctor()
		IL_0039: nop
		IL_003a: ret
	} // end of method HaulingPoint::.ctor

	.method private hidebysig specialname rtspecialname static 
		void .cctor () cil managed 
	{
		// Method begins at RVA 0x25fc
		// Header size: 1
		// Code size: 53 (0x35)
		.maxstack 8

		IL_0000: ldsfld class MoveThisHere.HaulingPoint/'<>c' MoveThisHere.HaulingPoint/'<>c'::'<>9'
		IL_0005: ldftn instance void MoveThisHere.HaulingPoint/'<>c'::'<.cctor>b__35_0'(class MoveThisHere.HaulingPoint, object)
		IL_000b: newobj instance void class [mscorlib]System.Action`2<class MoveThisHere.HaulingPoint, object>::.ctor(object, native int)
		IL_0010: newobj instance void class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<class MoveThisHere.HaulingPoint>::.ctor(class [mscorlib]System.Action`2<!0, object>)
		IL_0015: stsfld class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<class MoveThisHere.HaulingPoint> MoveThisHere.HaulingPoint::OnCopySettingsDelegate
		IL_001a: ldsfld class MoveThisHere.HaulingPoint/'<>c' MoveThisHere.HaulingPoint/'<>c'::'<>9'
		IL_001f: ldftn instance void MoveThisHere.HaulingPoint/'<>c'::'<.cctor>b__35_1'(class MoveThisHere.HaulingPoint, object)
		IL_0025: newobj instance void class [mscorlib]System.Action`2<class MoveThisHere.HaulingPoint, object>::.ctor(object, native int)
		IL_002a: newobj instance void class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<class MoveThisHere.HaulingPoint>::.ctor(class [mscorlib]System.Action`2<!0, object>)
		IL_002f: stsfld class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<class MoveThisHere.HaulingPoint> MoveThisHere.HaulingPoint::OnRefreshUserMenuDelegate
		IL_0034: ret
	} // end of method HaulingPoint::.cctor

	// Properties
	.property instance string SliderTitleKey()
	{
		.get instance string MoveThisHere.HaulingPoint::get_SliderTitleKey()
	}
	.property instance string SliderUnits()
	{
		.get instance string MoveThisHere.HaulingPoint::get_SliderUnits()
	}
	.property instance float32 AmountStored()
	{
		.get instance float32 MoveThisHere.HaulingPoint::get_AmountStored()
	}

} // end of class MoveThisHere.HaulingPoint

.class public auto ansi beforefieldinit MoveThisHere.DeconstructableHaulingPoint
	extends ['Assembly-CSharp']Workable
{
	// Nested Types
	.class nested private auto ansi sealed serializable beforefieldinit '<>c'
		extends [mscorlib]System.Object
	{
		.custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = (
			01 00 00 00
		)
		// Fields
		.field public static initonly class MoveThisHere.DeconstructableHaulingPoint/'<>c' '<>9'

		// Methods
		.method private hidebysig specialname rtspecialname static 
			void .cctor () cil managed 
		{
			// Method begins at RVA 0x3108
			// Header size: 1
			// Code size: 11 (0xb)
			.maxstack 8

			IL_0000: newobj instance void MoveThisHere.DeconstructableHaulingPoint/'<>c'::.ctor()
			IL_0005: stsfld class MoveThisHere.DeconstructableHaulingPoint/'<>c' MoveThisHere.DeconstructableHaulingPoint/'<>c'::'<>9'
			IL_000a: ret
		} // end of method '<>c'::.cctor

		.method public hidebysig specialname rtspecialname 
			instance void .ctor () cil managed 
		{
			// Method begins at RVA 0x3114
			// Header size: 1
			// Code size: 8 (0x8)
			.maxstack 8

			IL_0000: ldarg.0
			IL_0001: call instance void [mscorlib]System.Object::.ctor()
			IL_0006: nop
			IL_0007: ret
		} // end of method '<>c'::.ctor

		.method assembly hidebysig 
			instance void '<.cctor>b__9_0' (
				class MoveThisHere.DeconstructableHaulingPoint component,
				object data
			) cil managed 
		{
			// Method begins at RVA 0x311d
			// Header size: 1
			// Code size: 10 (0xa)
			.maxstack 8

			IL_0000: nop
			IL_0001: ldarg.1
			IL_0002: ldarg.2
			IL_0003: callvirt instance void MoveThisHere.DeconstructableHaulingPoint::OnRefreshUserMenu(object)
			IL_0008: nop
			IL_0009: ret
		} // end of method '<>c'::'<.cctor>b__9_0'

		.method assembly hidebysig 
			instance void '<.cctor>b__9_1' (
				class MoveThisHere.DeconstructableHaulingPoint component,
				object data
			) cil managed 
		{
			// Method begins at RVA 0x3128
			// Header size: 1
			// Code size: 9 (0x9)
			.maxstack 8

			IL_0000: nop
			IL_0001: ldarg.1
			IL_0002: callvirt instance void MoveThisHere.DeconstructableHaulingPoint::OnDeconstruct()
			IL_0007: nop
			IL_0008: ret
		} // end of method '<>c'::'<.cctor>b__9_1'

	} // end of class <>c


	// Fields
	.field private static initonly class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<class MoveThisHere.DeconstructableHaulingPoint> OnRefreshUserMenuDelegate
	.field private static initonly class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<class MoveThisHere.DeconstructableHaulingPoint> OnDeconstructDelegate

	// Methods
	.method private hidebysig specialname 
		instance valuetype ['Assembly-CSharp-firstpass']CellOffset[] get_placementOffsets () cil managed 
	{
		// Method begins at RVA 0x2634
		// Header size: 12
		// Code size: 53 (0x35)
		.maxstack 3
		.locals init (
			[0] class ['Assembly-CSharp']Building,
			[1] bool,
			[2] valuetype ['Assembly-CSharp-firstpass']CellOffset[]
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: call instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponent<class ['Assembly-CSharp']Building>()
		IL_0007: stloc.0
		IL_0008: ldloc.0
		IL_0009: ldnull
		IL_000a: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_000f: stloc.1
		IL_0010: ldloc.1
		IL_0011: brfalse.s IL_0022

		IL_0013: nop
		IL_0014: ldloc.0
		IL_0015: ldfld class ['Assembly-CSharp']BuildingDef ['Assembly-CSharp']Building::Def
		IL_001a: ldfld valuetype ['Assembly-CSharp-firstpass']CellOffset[] ['Assembly-CSharp']BuildingDef::PlacementOffsets
		IL_001f: stloc.2
		IL_0020: br.s IL_0033

		IL_0022: ldc.i4.0
		IL_0023: ldstr "There's some error with MoveThisHere mod that the developer doesn't understand"
		IL_0028: ldarg.0
		IL_0029: call void ['Assembly-CSharp-firstpass']Debug::Assert(bool, object, class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_002e: nop
		IL_002f: ldnull
		IL_0030: stloc.2
		IL_0031: br.s IL_0033

		IL_0033: ldloc.2
		IL_0034: ret
	} // end of method DeconstructableHaulingPoint::get_placementOffsets

	.method family hidebysig virtual 
		instance void OnPrefabInit () cil managed 
	{
		// Method begins at RVA 0x2678
		// Header size: 12
		// Code size: 90 (0x5a)
		.maxstack 3
		.locals init (
			[0] valuetype ['Assembly-CSharp-firstpass']CellOffset[][],
			[1] valuetype ['Assembly-CSharp-firstpass']CellOffset[],
			[2] valuetype ['Assembly-CSharp-firstpass']CellOffset[][]
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: call instance void ['Assembly-CSharp']Workable::OnPrefabInit()
		IL_0007: nop
		IL_0008: ldarg.0
		IL_0009: ldc.i4 493375141
		IL_000e: ldsfld class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<class MoveThisHere.DeconstructableHaulingPoint> MoveThisHere.DeconstructableHaulingPoint::OnRefreshUserMenuDelegate
		IL_0013: call instance int32 ['Assembly-CSharp-firstpass']KMonoBehaviour::Subscribe<class MoveThisHere.DeconstructableHaulingPoint>(int32, class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<!!0>)
		IL_0018: pop
		IL_0019: ldarg.0
		IL_001a: ldc.i4 -111137758 // 0xf9602c22
		IL_001f: ldsfld class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<class MoveThisHere.DeconstructableHaulingPoint> MoveThisHere.DeconstructableHaulingPoint::OnRefreshUserMenuDelegate
		IL_0024: call instance int32 ['Assembly-CSharp-firstpass']KMonoBehaviour::Subscribe<class MoveThisHere.DeconstructableHaulingPoint>(int32, class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<!!0>)
		IL_0029: pop
		IL_002a: ldarg.0
		IL_002b: ldc.i4 -790448070 // 0xd0e2b83a
		IL_0030: ldsfld class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<class MoveThisHere.DeconstructableHaulingPoint> MoveThisHere.DeconstructableHaulingPoint::OnDeconstructDelegate
		IL_0035: call instance int32 ['Assembly-CSharp-firstpass']KMonoBehaviour::Subscribe<class MoveThisHere.DeconstructableHaulingPoint>(int32, class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<!!0>)
		IL_003a: pop
		IL_003b: ldsfld valuetype ['Assembly-CSharp-firstpass']CellOffset[][] ['Assembly-CSharp']OffsetGroups::InvertedStandardTable
		IL_0040: stloc.0
		IL_0041: ldnull
		IL_0042: stloc.1
		IL_0043: ldarg.0
		IL_0044: call instance valuetype ['Assembly-CSharp-firstpass']CellOffset[] MoveThisHere.DeconstructableHaulingPoint::get_placementOffsets()
		IL_0049: ldloc.0
		IL_004a: ldloc.1
		IL_004b: call valuetype ['Assembly-CSharp-firstpass']CellOffset[][] ['Assembly-CSharp']OffsetGroups::BuildReachabilityTable(valuetype ['Assembly-CSharp-firstpass']CellOffset[], valuetype ['Assembly-CSharp-firstpass']CellOffset[][], valuetype ['Assembly-CSharp-firstpass']CellOffset[])
		IL_0050: stloc.2
		IL_0051: ldarg.0
		IL_0052: ldloc.2
		IL_0053: call instance void ['Assembly-CSharp']Workable::SetOffsetTable(valuetype ['Assembly-CSharp-firstpass']CellOffset[][])
		IL_0058: nop
		IL_0059: ret
	} // end of method DeconstructableHaulingPoint::OnPrefabInit

	.method family hidebysig virtual 
		instance void OnSpawn () cil managed 
	{
		// Method begins at RVA 0x26de
		// Header size: 1
		// Code size: 9 (0x9)
		.maxstack 8

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: call instance void ['Assembly-CSharp']Workable::OnSpawn()
		IL_0007: nop
		IL_0008: ret
	} // end of method DeconstructableHaulingPoint::OnSpawn

	.method public hidebysig 
		instance void OnDeconstruct () cil managed 
	{
		// Method begins at RVA 0x26e8
		// Header size: 12
		// Code size: 58 (0x3a)
		.maxstack 6
		.locals init (
			[0] class ['Assembly-CSharp']Storage,
			[1] class MoveThisHere.HaulingPoint,
			[2] valuetype [UnityEngine.CoreModule]UnityEngine.Vector3
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: call instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponent<class ['Assembly-CSharp']Storage>()
		IL_0007: stloc.0
		IL_0008: ldarg.0
		IL_0009: call instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponent<class MoveThisHere.HaulingPoint>()
		IL_000e: stloc.1
		IL_000f: ldloc.0
		IL_0010: ldloc.1
		IL_0011: ldfld bool MoveThisHere.HaulingPoint::willSpill
		IL_0016: ldloc.1
		IL_0017: ldfld bool MoveThisHere.HaulingPoint::willSpill
		IL_001c: ldloca.s 2
		IL_001e: initobj [UnityEngine.CoreModule]UnityEngine.Vector3
		IL_0024: ldloc.2
		IL_0025: ldc.i4.1
		IL_0026: ldnull
		IL_0027: callvirt instance void ['Assembly-CSharp']Storage::DropAll(bool, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, bool, class [mscorlib]System.Collections.Generic.List`1<class [UnityEngine.CoreModule]UnityEngine.GameObject>)
		IL_002c: nop
		IL_002d: ldarg.0
		IL_002e: call instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_0033: call void ['Assembly-CSharp-firstpass']TracesExtesions::DeleteObject(class [UnityEngine.CoreModule]UnityEngine.GameObject)
		IL_0038: nop
		IL_0039: ret
	} // end of method DeconstructableHaulingPoint::OnDeconstruct

	.method private hidebysig 
		instance void OnRefreshUserMenu (
			object data
		) cil managed 
	{
		// Method begins at RVA 0x2730
		// Header size: 12
		// Code size: 92 (0x5c)
		.maxstack 9
		.locals init (
			[0] bool,
			[1] class ['Assembly-CSharp']KIconButtonMenu/ButtonInfo
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldsfld valuetype ['Assembly-CSharp-firstpass']Tag ['Assembly-CSharp']GameTags::Stored
		IL_0007: call bool ['Assembly-CSharp']KPrefabIDExtensions::HasTag(class [UnityEngine.CoreModule]UnityEngine.Component, valuetype ['Assembly-CSharp-firstpass']Tag)
		IL_000c: ldc.i4.0
		IL_000d: ceq
		IL_000f: stloc.0
		IL_0010: ldloc.0
		IL_0011: brfalse.s IL_005b

		IL_0013: nop
		IL_0014: ldstr "action_deconstruct"
		IL_0019: ldstr "Remove"
		IL_001e: ldarg.0
		IL_001f: ldftn instance void MoveThisHere.DeconstructableHaulingPoint::OnDeconstruct()
		IL_0025: newobj instance void [mscorlib]System.Action::.ctor(object, native int)
		IL_002a: ldc.i4 278
		IL_002f: ldnull
		IL_0030: ldnull
		IL_0031: ldnull
		IL_0032: ldstr "Remove this hauling point and drop all items here"
		IL_0037: ldc.i4.1
		IL_0038: newobj instance void ['Assembly-CSharp']KIconButtonMenu/ButtonInfo::.ctor(string, string, class [mscorlib]System.Action, valuetype ['Assembly-CSharp-firstpass']Action, class [mscorlib]System.Action`1<class [UnityEngine.CoreModule]UnityEngine.GameObject>, class [mscorlib]System.Action`1<class ['Assembly-CSharp']KIconButtonMenu/ButtonInfo>, class [UnityEngine.CoreModule]UnityEngine.Texture, string, bool)
		IL_003d: stloc.1
		IL_003e: call class ['Assembly-CSharp']Game ['Assembly-CSharp']Game::get_Instance()
		IL_0043: ldfld class ['Assembly-CSharp']UserMenu ['Assembly-CSharp']Game::userMenu
		IL_0048: ldarg.0
		IL_0049: call instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_004e: ldloc.1
		IL_004f: ldc.r4 0.0
		IL_0054: callvirt instance void ['Assembly-CSharp']UserMenu::AddButton(class [UnityEngine.CoreModule]UnityEngine.GameObject, class ['Assembly-CSharp']KIconButtonMenu/ButtonInfo, float32)
		IL_0059: nop
		IL_005a: nop

		IL_005b: ret
	} // end of method DeconstructableHaulingPoint::OnRefreshUserMenu

	.method public hidebysig specialname rtspecialname 
		instance void .ctor () cil managed 
	{
		// Method begins at RVA 0x2798
		// Header size: 1
		// Code size: 8 (0x8)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance void ['Assembly-CSharp']Workable::.ctor()
		IL_0006: nop
		IL_0007: ret
	} // end of method DeconstructableHaulingPoint::.ctor

	.method private hidebysig specialname rtspecialname static 
		void .cctor () cil managed 
	{
		// Method begins at RVA 0x27a1
		// Header size: 1
		// Code size: 53 (0x35)
		.maxstack 8

		IL_0000: ldsfld class MoveThisHere.DeconstructableHaulingPoint/'<>c' MoveThisHere.DeconstructableHaulingPoint/'<>c'::'<>9'
		IL_0005: ldftn instance void MoveThisHere.DeconstructableHaulingPoint/'<>c'::'<.cctor>b__9_0'(class MoveThisHere.DeconstructableHaulingPoint, object)
		IL_000b: newobj instance void class [mscorlib]System.Action`2<class MoveThisHere.DeconstructableHaulingPoint, object>::.ctor(object, native int)
		IL_0010: newobj instance void class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<class MoveThisHere.DeconstructableHaulingPoint>::.ctor(class [mscorlib]System.Action`2<!0, object>)
		IL_0015: stsfld class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<class MoveThisHere.DeconstructableHaulingPoint> MoveThisHere.DeconstructableHaulingPoint::OnRefreshUserMenuDelegate
		IL_001a: ldsfld class MoveThisHere.DeconstructableHaulingPoint/'<>c' MoveThisHere.DeconstructableHaulingPoint/'<>c'::'<>9'
		IL_001f: ldftn instance void MoveThisHere.DeconstructableHaulingPoint/'<>c'::'<.cctor>b__9_1'(class MoveThisHere.DeconstructableHaulingPoint, object)
		IL_0025: newobj instance void class [mscorlib]System.Action`2<class MoveThisHere.DeconstructableHaulingPoint, object>::.ctor(object, native int)
		IL_002a: newobj instance void class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<class MoveThisHere.DeconstructableHaulingPoint>::.ctor(class [mscorlib]System.Action`2<!0, object>)
		IL_002f: stsfld class ['Assembly-CSharp-firstpass']EventSystem/IntraObjectHandler`1<class MoveThisHere.DeconstructableHaulingPoint> MoveThisHere.DeconstructableHaulingPoint::OnDeconstructDelegate
		IL_0034: ret
	} // end of method DeconstructableHaulingPoint::.cctor

	// Properties
	.property instance valuetype ['Assembly-CSharp-firstpass']CellOffset[] placementOffsets()
	{
		.get instance valuetype ['Assembly-CSharp-firstpass']CellOffset[] MoveThisHere.DeconstructableHaulingPoint::get_placementOffsets()
	}

} // end of class MoveThisHere.DeconstructableHaulingPoint

.class public auto ansi beforefieldinit MoveThisHere.FilteredStorageHaulingPoint
	extends [mscorlib]System.Object
{
	// Fields
	.field public static initonly valuetype ['Assembly-CSharp-firstpass']HashedString FULL_PORT_ID
	.field private class ['Assembly-CSharp-firstpass']KMonoBehaviour root
	.field private class ['Assembly-CSharp']FetchList2 fetchList
	.field private class ['Assembly-CSharp']IUserControlledCapacity capacityControl
	.field private class ['Assembly-CSharp']TreeFilterable filterable
	.field private class ['Assembly-CSharp']Storage 'storage'
	.field private class ['Assembly-CSharp']MeterController meter
	.field private class ['Assembly-CSharp']MeterController logicMeter
	.field private valuetype ['Assembly-CSharp-firstpass']Tag[] forbiddenTags
	.field private bool hasMeter
	.field private bool useLogicMeter
	.field private class ['Assembly-CSharp']ChoreType choreType

	// Methods
	.method public hidebysig 
		instance void SetHasMeter (
			bool has_meter
		) cil managed 
	{
		// Method begins at RVA 0x27d7
		// Header size: 1
		// Code size: 9 (0x9)
		.maxstack 8

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldarg.1
		IL_0003: stfld bool MoveThisHere.FilteredStorageHaulingPoint::hasMeter
		IL_0008: ret
	} // end of method FilteredStorageHaulingPoint::SetHasMeter

	.method public hidebysig specialname rtspecialname 
		instance void .ctor (
			class ['Assembly-CSharp-firstpass']KMonoBehaviour root,
			valuetype ['Assembly-CSharp-firstpass']Tag[] forbidden_tags,
			class ['Assembly-CSharp']IUserControlledCapacity capacity_control,
			bool use_logic_meter,
			class ['Assembly-CSharp']ChoreType fetch_chore_type
		) cil managed 
	{
		// Method begins at RVA 0x27e4
		// Header size: 12
		// Code size: 224 (0xe0)
		.maxstack 4
		.locals init (
			[0] class ['Assembly-CSharp']TreeFilterable
		)

		IL_0000: ldarg.0
		IL_0001: ldc.i4.1
		IL_0002: stfld bool MoveThisHere.FilteredStorageHaulingPoint::hasMeter
		IL_0007: ldarg.0
		IL_0008: call instance void [mscorlib]System.Object::.ctor()
		IL_000d: nop
		IL_000e: nop
		IL_000f: ldarg.0
		IL_0010: ldarg.1
		IL_0011: stfld class ['Assembly-CSharp-firstpass']KMonoBehaviour MoveThisHere.FilteredStorageHaulingPoint::root
		IL_0016: ldarg.0
		IL_0017: ldarg.2
		IL_0018: stfld valuetype ['Assembly-CSharp-firstpass']Tag[] MoveThisHere.FilteredStorageHaulingPoint::forbiddenTags
		IL_001d: ldarg.0
		IL_001e: ldarg.3
		IL_001f: stfld class ['Assembly-CSharp']IUserControlledCapacity MoveThisHere.FilteredStorageHaulingPoint::capacityControl
		IL_0024: ldarg.0
		IL_0025: ldarg.s use_logic_meter
		IL_0027: stfld bool MoveThisHere.FilteredStorageHaulingPoint::useLogicMeter
		IL_002c: ldarg.0
		IL_002d: ldarg.s fetch_chore_type
		IL_002f: stfld class ['Assembly-CSharp']ChoreType MoveThisHere.FilteredStorageHaulingPoint::choreType
		IL_0034: ldarg.1
		IL_0035: ldc.i4 -1697596308 // 0x9ad0bc6c
		IL_003a: ldarg.0
		IL_003b: ldftn instance void MoveThisHere.FilteredStorageHaulingPoint::OnStorageChanged(object)
		IL_0041: newobj instance void class [mscorlib]System.Action`1<object>::.ctor(object, native int)
		IL_0046: callvirt instance int32 ['Assembly-CSharp-firstpass']KMonoBehaviour::Subscribe(int32, class [mscorlib]System.Action`1<object>)
		IL_004b: pop
		IL_004c: ldarg.1
		IL_004d: ldc.i4 -543130682 // 0xdfa07bc6
		IL_0052: ldarg.0
		IL_0053: ldftn instance void MoveThisHere.FilteredStorageHaulingPoint::OnUserSettingsChanged(object)
		IL_0059: newobj instance void class [mscorlib]System.Action`1<object>::.ctor(object, native int)
		IL_005e: callvirt instance int32 ['Assembly-CSharp-firstpass']KMonoBehaviour::Subscribe(int32, class [mscorlib]System.Action`1<object>)
		IL_0063: pop
		IL_0064: ldarg.0
		IL_0065: ldarg.1
		IL_0066: callvirt instance !!0 ['Assembly-CSharp-firstpass']KMonoBehaviour::FindOrAdd<class ['Assembly-CSharp']TreeFilterable>()
		IL_006b: stfld class ['Assembly-CSharp']TreeFilterable MoveThisHere.FilteredStorageHaulingPoint::filterable
		IL_0070: ldarg.0
		IL_0071: ldfld class ['Assembly-CSharp']TreeFilterable MoveThisHere.FilteredStorageHaulingPoint::filterable
		IL_0076: stloc.0
		IL_0077: ldloc.0
		IL_0078: ldloc.0
		IL_0079: ldfld class [mscorlib]System.Action`1<class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>> ['Assembly-CSharp']TreeFilterable::OnFilterChanged
		IL_007e: ldarg.0
		IL_007f: ldftn instance void MoveThisHere.FilteredStorageHaulingPoint::OnFilterChanged(class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>)
		IL_0085: newobj instance void class [mscorlib]System.Action`1<class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>>::.ctor(object, native int)
		IL_008a: call class [mscorlib]System.Delegate [mscorlib]System.Delegate::Combine(class [mscorlib]System.Delegate, class [mscorlib]System.Delegate)
		IL_008f: castclass class [mscorlib]System.Action`1<class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>>
		IL_0094: stfld class [mscorlib]System.Action`1<class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>> ['Assembly-CSharp']TreeFilterable::OnFilterChanged
		IL_0099: ldarg.0
		IL_009a: ldarg.1
		IL_009b: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponent<class ['Assembly-CSharp']Storage>()
		IL_00a0: stfld class ['Assembly-CSharp']Storage MoveThisHere.FilteredStorageHaulingPoint::'storage'
		IL_00a5: ldarg.0
		IL_00a6: ldfld class ['Assembly-CSharp']Storage MoveThisHere.FilteredStorageHaulingPoint::'storage'
		IL_00ab: ldc.i4 644822890
		IL_00b0: ldarg.0
		IL_00b1: ldftn instance void MoveThisHere.FilteredStorageHaulingPoint::OnOnlyFetchMarkedItemsSettingChanged(object)
		IL_00b7: newobj instance void class [mscorlib]System.Action`1<object>::.ctor(object, native int)
		IL_00bc: callvirt instance int32 ['Assembly-CSharp-firstpass']KMonoBehaviour::Subscribe(int32, class [mscorlib]System.Action`1<object>)
		IL_00c1: pop
		IL_00c2: ldarg.0
		IL_00c3: ldfld class ['Assembly-CSharp']Storage MoveThisHere.FilteredStorageHaulingPoint::'storage'
		IL_00c8: ldc.i4 -1852328367 // 0x9197b651
		IL_00cd: ldarg.0
		IL_00ce: ldftn instance void MoveThisHere.FilteredStorageHaulingPoint::OnFunctionalChanged(object)
		IL_00d4: newobj instance void class [mscorlib]System.Action`1<object>::.ctor(object, native int)
		IL_00d9: callvirt instance int32 ['Assembly-CSharp-firstpass']KMonoBehaviour::Subscribe(int32, class [mscorlib]System.Action`1<object>)
		IL_00de: pop
		IL_00df: ret
	} // end of method FilteredStorageHaulingPoint::.ctor

	.method private hidebysig 
		instance void OnOnlyFetchMarkedItemsSettingChanged (
			object data
		) cil managed 
	{
		// Method begins at RVA 0x28d0
		// Header size: 1
		// Code size: 20 (0x14)
		.maxstack 8

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldarg.0
		IL_0003: ldfld class ['Assembly-CSharp']TreeFilterable MoveThisHere.FilteredStorageHaulingPoint::filterable
		IL_0008: callvirt instance class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag> ['Assembly-CSharp']TreeFilterable::GetTags()
		IL_000d: call instance void MoveThisHere.FilteredStorageHaulingPoint::OnFilterChanged(class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>)
		IL_0012: nop
		IL_0013: ret
	} // end of method FilteredStorageHaulingPoint::OnOnlyFetchMarkedItemsSettingChanged

	.method private hidebysig 
		instance void CreateMeter () cil managed 
	{
		// Method begins at RVA 0x28e8
		// Header size: 12
		// Code size: 71 (0x47)
		.maxstack 10
		.locals init (
			[0] bool
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldfld bool MoveThisHere.FilteredStorageHaulingPoint::hasMeter
		IL_0007: stloc.0
		IL_0008: ldloc.0
		IL_0009: brfalse.s IL_0046

		IL_000b: nop
		IL_000c: ldarg.0
		IL_000d: ldarg.0
		IL_000e: ldfld class ['Assembly-CSharp-firstpass']KMonoBehaviour MoveThisHere.FilteredStorageHaulingPoint::root
		IL_0013: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponent<class ['Assembly-CSharp']KBatchedAnimController>()
		IL_0018: ldstr "meter_target"
		IL_001d: ldstr "meter"
		IL_0022: ldc.i4.0
		IL_0023: ldc.i4.s -2
		IL_0025: ldc.i4.2
		IL_0026: newarr [mscorlib]System.String
		IL_002b: dup
		IL_002c: ldc.i4.0
		IL_002d: ldstr "meter_frame"
		IL_0032: stelem.ref
		IL_0033: dup
		IL_0034: ldc.i4.1
		IL_0035: ldstr "meter_level"
		IL_003a: stelem.ref
		IL_003b: newobj instance void ['Assembly-CSharp']MeterController::.ctor(class ['Assembly-CSharp']KAnimControllerBase, string, string, valuetype ['Assembly-CSharp']Meter/Offset, valuetype ['Assembly-CSharp']Grid/SceneLayer, string[])
		IL_0040: stfld class ['Assembly-CSharp']MeterController MoveThisHere.FilteredStorageHaulingPoint::meter
		IL_0045: nop

		IL_0046: ret
	} // end of method FilteredStorageHaulingPoint::CreateMeter

	.method private hidebysig 
		instance void CreateLogicMeter () cil managed 
	{
		// Method begins at RVA 0x293c
		// Header size: 12
		// Code size: 54 (0x36)
		.maxstack 7
		.locals init (
			[0] bool
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldfld bool MoveThisHere.FilteredStorageHaulingPoint::hasMeter
		IL_0007: stloc.0
		IL_0008: ldloc.0
		IL_0009: brfalse.s IL_0035

		IL_000b: nop
		IL_000c: ldarg.0
		IL_000d: ldarg.0
		IL_000e: ldfld class ['Assembly-CSharp-firstpass']KMonoBehaviour MoveThisHere.FilteredStorageHaulingPoint::root
		IL_0013: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponent<class ['Assembly-CSharp']KBatchedAnimController>()
		IL_0018: ldstr "logicmeter_target"
		IL_001d: ldstr "logicmeter"
		IL_0022: ldc.i4.0
		IL_0023: ldc.i4.s -2
		IL_0025: call !!0[] [mscorlib]System.Array::Empty<string>()
		IL_002a: newobj instance void ['Assembly-CSharp']MeterController::.ctor(class ['Assembly-CSharp']KAnimControllerBase, string, string, valuetype ['Assembly-CSharp']Meter/Offset, valuetype ['Assembly-CSharp']Grid/SceneLayer, string[])
		IL_002f: stfld class ['Assembly-CSharp']MeterController MoveThisHere.FilteredStorageHaulingPoint::logicMeter
		IL_0034: nop

		IL_0035: ret
	} // end of method FilteredStorageHaulingPoint::CreateLogicMeter

	.method public hidebysig 
		instance void CleanUp () cil managed 
	{
		// Method begins at RVA 0x2980
		// Header size: 12
		// Code size: 93 (0x5d)
		.maxstack 4
		.locals init (
			[0] bool,
			[1] class ['Assembly-CSharp']TreeFilterable,
			[2] bool
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldfld class ['Assembly-CSharp']TreeFilterable MoveThisHere.FilteredStorageHaulingPoint::filterable
		IL_0007: ldnull
		IL_0008: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_000d: stloc.0
		IL_000e: ldloc.0
		IL_000f: brfalse.s IL_003c

		IL_0011: nop
		IL_0012: ldarg.0
		IL_0013: ldfld class ['Assembly-CSharp']TreeFilterable MoveThisHere.FilteredStorageHaulingPoint::filterable
		IL_0018: stloc.1
		IL_0019: ldloc.1
		IL_001a: ldloc.1
		IL_001b: ldfld class [mscorlib]System.Action`1<class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>> ['Assembly-CSharp']TreeFilterable::OnFilterChanged
		IL_0020: ldarg.0
		IL_0021: ldftn instance void MoveThisHere.FilteredStorageHaulingPoint::OnFilterChanged(class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>)
		IL_0027: newobj instance void class [mscorlib]System.Action`1<class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>>::.ctor(object, native int)
		IL_002c: call class [mscorlib]System.Delegate [mscorlib]System.Delegate::Remove(class [mscorlib]System.Delegate, class [mscorlib]System.Delegate)
		IL_0031: castclass class [mscorlib]System.Action`1<class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>>
		IL_0036: stfld class [mscorlib]System.Action`1<class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>> ['Assembly-CSharp']TreeFilterable::OnFilterChanged
		IL_003b: nop

		IL_003c: ldarg.0
		IL_003d: ldfld class ['Assembly-CSharp']FetchList2 MoveThisHere.FilteredStorageHaulingPoint::fetchList
		IL_0042: ldnull
		IL_0043: cgt.un
		IL_0045: stloc.2
		IL_0046: ldloc.2
		IL_0047: brfalse.s IL_005c

		IL_0049: nop
		IL_004a: ldarg.0
		IL_004b: ldfld class ['Assembly-CSharp']FetchList2 MoveThisHere.FilteredStorageHaulingPoint::fetchList
		IL_0050: ldstr "Parent destroyed"
		IL_0055: callvirt instance void ['Assembly-CSharp']FetchList2::Cancel(string)
		IL_005a: nop
		IL_005b: nop

		IL_005c: ret
	} // end of method FilteredStorageHaulingPoint::CleanUp

	.method public hidebysig 
		instance void FilterChanged () cil managed 
	{
		// Method begins at RVA 0x29ec
		// Header size: 12
		// Code size: 91 (0x5b)
		.maxstack 2
		.locals init (
			[0] bool,
			[1] bool,
			[2] bool
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldfld bool MoveThisHere.FilteredStorageHaulingPoint::hasMeter
		IL_0007: stloc.0
		IL_0008: ldloc.0
		IL_0009: brfalse.s IL_0041

		IL_000b: nop
		IL_000c: ldarg.0
		IL_000d: ldfld class ['Assembly-CSharp']MeterController MoveThisHere.FilteredStorageHaulingPoint::meter
		IL_0012: ldnull
		IL_0013: ceq
		IL_0015: stloc.1
		IL_0016: ldloc.1
		IL_0017: brfalse.s IL_0022

		IL_0019: nop
		IL_001a: ldarg.0
		IL_001b: call instance void MoveThisHere.FilteredStorageHaulingPoint::CreateMeter()
		IL_0020: nop
		IL_0021: nop

		IL_0022: ldarg.0
		IL_0023: ldfld class ['Assembly-CSharp']MeterController MoveThisHere.FilteredStorageHaulingPoint::logicMeter
		IL_0028: brtrue.s IL_0032

		IL_002a: ldarg.0
		IL_002b: ldfld bool MoveThisHere.FilteredStorageHaulingPoint::useLogicMeter
		IL_0030: br.s IL_0033

		IL_0032: ldc.i4.0

		IL_0033: stloc.2
		IL_0034: ldloc.2
		IL_0035: brfalse.s IL_0040

		IL_0037: nop
		IL_0038: ldarg.0
		IL_0039: call instance void MoveThisHere.FilteredStorageHaulingPoint::CreateLogicMeter()
		IL_003e: nop
		IL_003f: nop

		IL_0040: nop

		IL_0041: ldarg.0
		IL_0042: ldarg.0
		IL_0043: ldfld class ['Assembly-CSharp']TreeFilterable MoveThisHere.FilteredStorageHaulingPoint::filterable
		IL_0048: callvirt instance class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag> ['Assembly-CSharp']TreeFilterable::GetTags()
		IL_004d: call instance void MoveThisHere.FilteredStorageHaulingPoint::OnFilterChanged(class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>)
		IL_0052: nop
		IL_0053: ldarg.0
		IL_0054: call instance void MoveThisHere.FilteredStorageHaulingPoint::UpdateMeter()
		IL_0059: nop
		IL_005a: ret
	} // end of method FilteredStorageHaulingPoint::FilterChanged

	.method private hidebysig 
		instance void OnUserSettingsChanged (
			object data
		) cil managed 
	{
		// Method begins at RVA 0x2a53
		// Header size: 1
		// Code size: 27 (0x1b)
		.maxstack 8

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldarg.0
		IL_0003: ldfld class ['Assembly-CSharp']TreeFilterable MoveThisHere.FilteredStorageHaulingPoint::filterable
		IL_0008: callvirt instance class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag> ['Assembly-CSharp']TreeFilterable::GetTags()
		IL_000d: call instance void MoveThisHere.FilteredStorageHaulingPoint::OnFilterChanged(class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>)
		IL_0012: nop
		IL_0013: ldarg.0
		IL_0014: call instance void MoveThisHere.FilteredStorageHaulingPoint::UpdateMeter()
		IL_0019: nop
		IL_001a: ret
	} // end of method FilteredStorageHaulingPoint::OnUserSettingsChanged

	.method private hidebysig 
		instance void OnStorageChanged (
			object data
		) cil managed 
	{
		// Method begins at RVA 0x2a70
		// Header size: 12
		// Code size: 42 (0x2a)
		.maxstack 2
		.locals init (
			[0] bool
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldfld class ['Assembly-CSharp']FetchList2 MoveThisHere.FilteredStorageHaulingPoint::fetchList
		IL_0007: ldnull
		IL_0008: ceq
		IL_000a: stloc.0
		IL_000b: ldloc.0
		IL_000c: brfalse.s IL_0022

		IL_000e: nop
		IL_000f: ldarg.0
		IL_0010: ldarg.0
		IL_0011: ldfld class ['Assembly-CSharp']TreeFilterable MoveThisHere.FilteredStorageHaulingPoint::filterable
		IL_0016: callvirt instance class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag> ['Assembly-CSharp']TreeFilterable::GetTags()
		IL_001b: call instance void MoveThisHere.FilteredStorageHaulingPoint::OnFilterChanged(class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>)
		IL_0020: nop
		IL_0021: nop

		IL_0022: ldarg.0
		IL_0023: call instance void MoveThisHere.FilteredStorageHaulingPoint::UpdateMeter()
		IL_0028: nop
		IL_0029: ret
	} // end of method FilteredStorageHaulingPoint::OnStorageChanged

	.method private hidebysig 
		instance void OnFunctionalChanged (
			object data
		) cil managed 
	{
		// Method begins at RVA 0x2aa6
		// Header size: 1
		// Code size: 20 (0x14)
		.maxstack 8

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldarg.0
		IL_0003: ldfld class ['Assembly-CSharp']TreeFilterable MoveThisHere.FilteredStorageHaulingPoint::filterable
		IL_0008: callvirt instance class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag> ['Assembly-CSharp']TreeFilterable::GetTags()
		IL_000d: call instance void MoveThisHere.FilteredStorageHaulingPoint::OnFilterChanged(class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>)
		IL_0012: nop
		IL_0013: ret
	} // end of method FilteredStorageHaulingPoint::OnFunctionalChanged

	.method private hidebysig 
		instance void UpdateMeter () cil managed 
	{
		// Method begins at RVA 0x2abc
		// Header size: 12
		// Code size: 51 (0x33)
		.maxstack 2
		.locals init (
			[0] float32,
			[1] float32,
			[2] bool
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: call instance float32 MoveThisHere.FilteredStorageHaulingPoint::GetMaxCapacityMinusStorageMargin()
		IL_0007: stloc.0
		IL_0008: ldarg.0
		IL_0009: call instance float32 MoveThisHere.FilteredStorageHaulingPoint::GetAmountStored()
		IL_000e: ldloc.0
		IL_000f: div
		IL_0010: call float32 [UnityEngine.CoreModule]UnityEngine.Mathf::Clamp01(float32)
		IL_0015: stloc.1
		IL_0016: ldarg.0
		IL_0017: ldfld class ['Assembly-CSharp']MeterController MoveThisHere.FilteredStorageHaulingPoint::meter
		IL_001c: ldnull
		IL_001d: cgt.un
		IL_001f: stloc.2
		IL_0020: ldloc.2
		IL_0021: brfalse.s IL_0032

		IL_0023: nop
		IL_0024: ldarg.0
		IL_0025: ldfld class ['Assembly-CSharp']MeterController MoveThisHere.FilteredStorageHaulingPoint::meter
		IL_002a: ldloc.1
		IL_002b: callvirt instance void ['Assembly-CSharp']MeterController::SetPositionPercent(float32)
		IL_0030: nop
		IL_0031: nop

		IL_0032: ret
	} // end of method FilteredStorageHaulingPoint::UpdateMeter

	.method public hidebysig 
		instance bool IsFull () cil managed 
	{
		// Method begins at RVA 0x2afc
		// Header size: 12
		// Code size: 76 (0x4c)
		.maxstack 2
		.locals init (
			[0] float32,
			[1] float32,
			[2] bool,
			[3] bool,
			[4] bool
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: call instance float32 MoveThisHere.FilteredStorageHaulingPoint::GetMaxCapacityMinusStorageMargin()
		IL_0007: stloc.0
		IL_0008: ldarg.0
		IL_0009: call instance float32 MoveThisHere.FilteredStorageHaulingPoint::GetAmountStored()
		IL_000e: ldloc.0
		IL_000f: div
		IL_0010: call float32 [UnityEngine.CoreModule]UnityEngine.Mathf::Clamp01(float32)
		IL_0015: stloc.1
		IL_0016: ldarg.0
		IL_0017: ldfld class ['Assembly-CSharp']MeterController MoveThisHere.FilteredStorageHaulingPoint::meter
		IL_001c: ldnull
		IL_001d: cgt.un
		IL_001f: stloc.2
		IL_0020: ldloc.2
		IL_0021: brfalse.s IL_0032

		IL_0023: nop
		IL_0024: ldarg.0
		IL_0025: ldfld class ['Assembly-CSharp']MeterController MoveThisHere.FilteredStorageHaulingPoint::meter
		IL_002a: ldloc.1
		IL_002b: callvirt instance void ['Assembly-CSharp']MeterController::SetPositionPercent(float32)
		IL_0030: nop
		IL_0031: nop

		IL_0032: ldloc.1
		IL_0033: ldc.r4 1
		IL_0038: clt.un
		IL_003a: stloc.3
		IL_003b: ldloc.3
		IL_003c: brfalse.s IL_0044

		IL_003e: nop
		IL_003f: ldc.i4.0
		IL_0040: stloc.s 4
		IL_0042: br.s IL_0049

		IL_0044: ldc.i4.1
		IL_0045: stloc.s 4
		IL_0047: br.s IL_0049

		IL_0049: ldloc.s 4
		IL_004b: ret
	} // end of method FilteredStorageHaulingPoint::IsFull

	.method private hidebysig 
		instance void OnFetchComplete () cil managed 
	{
		// Method begins at RVA 0x2b54
		// Header size: 1
		// Code size: 20 (0x14)
		.maxstack 8

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldarg.0
		IL_0003: ldfld class ['Assembly-CSharp']TreeFilterable MoveThisHere.FilteredStorageHaulingPoint::filterable
		IL_0008: callvirt instance class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag> ['Assembly-CSharp']TreeFilterable::GetTags()
		IL_000d: call instance void MoveThisHere.FilteredStorageHaulingPoint::OnFilterChanged(class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>)
		IL_0012: nop
		IL_0013: ret
	} // end of method FilteredStorageHaulingPoint::OnFetchComplete

	.method private hidebysig 
		instance float32 GetMaxCapacity () cil managed 
	{
		// Method begins at RVA 0x2b6c
		// Header size: 12
		// Code size: 52 (0x34)
		.maxstack 2
		.locals init (
			[0] float32,
			[1] bool,
			[2] float32
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldfld class ['Assembly-CSharp']Storage MoveThisHere.FilteredStorageHaulingPoint::'storage'
		IL_0007: ldfld float32 ['Assembly-CSharp']Storage::capacityKg
		IL_000c: stloc.0
		IL_000d: ldarg.0
		IL_000e: ldfld class ['Assembly-CSharp']IUserControlledCapacity MoveThisHere.FilteredStorageHaulingPoint::capacityControl
		IL_0013: ldnull
		IL_0014: cgt.un
		IL_0016: stloc.1
		IL_0017: ldloc.1
		IL_0018: brfalse.s IL_002e

		IL_001a: nop
		IL_001b: ldloc.0
		IL_001c: ldarg.0
		IL_001d: ldfld class ['Assembly-CSharp']IUserControlledCapacity MoveThisHere.FilteredStorageHaulingPoint::capacityControl
		IL_0022: callvirt instance float32 ['Assembly-CSharp']IUserControlledCapacity::get_UserMaxCapacity()
		IL_0027: call float32 [UnityEngine.CoreModule]UnityEngine.Mathf::Min(float32, float32)
		IL_002c: stloc.0
		IL_002d: nop

		IL_002e: ldloc.0
		IL_002f: stloc.2
		IL_0030: br.s IL_0032

		IL_0032: ldloc.2
		IL_0033: ret
	} // end of method FilteredStorageHaulingPoint::GetMaxCapacity

	.method private hidebysig 
		instance float32 GetMaxCapacityMinusStorageMargin () cil managed 
	{
		// Method begins at RVA 0x2bac
		// Header size: 12
		// Code size: 24 (0x18)
		.maxstack 2
		.locals init (
			[0] float32
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: call instance float32 MoveThisHere.FilteredStorageHaulingPoint::GetMaxCapacity()
		IL_0007: ldarg.0
		IL_0008: ldfld class ['Assembly-CSharp']Storage MoveThisHere.FilteredStorageHaulingPoint::'storage'
		IL_000d: ldfld float32 ['Assembly-CSharp']Storage::storageFullMargin
		IL_0012: sub
		IL_0013: stloc.0
		IL_0014: br.s IL_0016

		IL_0016: ldloc.0
		IL_0017: ret
	} // end of method FilteredStorageHaulingPoint::GetMaxCapacityMinusStorageMargin

	.method private hidebysig 
		instance float32 GetAmountStored () cil managed 
	{
		// Method begins at RVA 0x2bd0
		// Header size: 12
		// Code size: 46 (0x2e)
		.maxstack 2
		.locals init (
			[0] float32,
			[1] bool,
			[2] float32
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldfld class ['Assembly-CSharp']Storage MoveThisHere.FilteredStorageHaulingPoint::'storage'
		IL_0007: callvirt instance float32 ['Assembly-CSharp']Storage::MassStored()
		IL_000c: stloc.0
		IL_000d: ldarg.0
		IL_000e: ldfld class ['Assembly-CSharp']IUserControlledCapacity MoveThisHere.FilteredStorageHaulingPoint::capacityControl
		IL_0013: ldnull
		IL_0014: cgt.un
		IL_0016: stloc.1
		IL_0017: ldloc.1
		IL_0018: brfalse.s IL_0028

		IL_001a: nop
		IL_001b: ldarg.0
		IL_001c: ldfld class ['Assembly-CSharp']IUserControlledCapacity MoveThisHere.FilteredStorageHaulingPoint::capacityControl
		IL_0021: callvirt instance float32 ['Assembly-CSharp']IUserControlledCapacity::get_AmountStored()
		IL_0026: stloc.0
		IL_0027: nop

		IL_0028: ldloc.0
		IL_0029: stloc.2
		IL_002a: br.s IL_002c

		IL_002c: ldloc.2
		IL_002d: ret
	} // end of method FilteredStorageHaulingPoint::GetAmountStored

	.method private hidebysig 
		instance bool IsFunctional () cil managed 
	{
		// Method begins at RVA 0x2c0c
		// Header size: 12
		// Code size: 43 (0x2b)
		.maxstack 2
		.locals init (
			[0] class ['Assembly-CSharp']Operational,
			[1] bool,
			[2] bool
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldfld class ['Assembly-CSharp']Storage MoveThisHere.FilteredStorageHaulingPoint::'storage'
		IL_0007: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponent<class ['Assembly-CSharp']Operational>()
		IL_000c: stloc.0
		IL_000d: ldloc.0
		IL_000e: ldnull
		IL_000f: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_0014: ldc.i4.0
		IL_0015: ceq
		IL_0017: stloc.1
		IL_0018: ldloc.1
		IL_0019: brfalse.s IL_0025

		IL_001b: nop
		IL_001c: ldloc.0
		IL_001d: callvirt instance bool ['Assembly-CSharp']Operational::get_IsFunctional()
		IL_0022: stloc.2
		IL_0023: br.s IL_0029

		IL_0025: ldc.i4.1
		IL_0026: stloc.2
		IL_0027: br.s IL_0029

		IL_0029: ldloc.2
		IL_002a: ret
	} // end of method FilteredStorageHaulingPoint::IsFunctional

	.method public hidebysig 
		instance void SetForbiddenTags (
			valuetype ['Assembly-CSharp-firstpass']Tag[] forbidden_tags
		) cil managed 
	{
		// Method begins at RVA 0x2c43
		// Header size: 1
		// Code size: 9 (0x9)
		.maxstack 8

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldarg.1
		IL_0003: stfld valuetype ['Assembly-CSharp-firstpass']Tag[] MoveThisHere.FilteredStorageHaulingPoint::forbiddenTags
		IL_0008: ret
	} // end of method FilteredStorageHaulingPoint::SetForbiddenTags

	.method private hidebysig 
		instance void OnFilterChanged (
			class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag> tags
		) cil managed 
	{
		// Method begins at RVA 0x2c50
		// Header size: 12
		// Code size: 217 (0xd9)
		.maxstack 5
		.locals init (
			[0] bool,
			[1] float32,
			[2] float32,
			[3] float32,
			[4] bool,
			[5] bool
		)

		IL_0000: nop
		IL_0001: ldarg.1
		IL_0002: brfalse.s IL_000f

		IL_0004: ldarg.1
		IL_0005: callvirt instance int32 class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>::get_Count()
		IL_000a: ldc.i4.0
		IL_000b: cgt.un
		IL_000d: br.s IL_0010

		IL_000f: ldc.i4.0

		IL_0010: stloc.0
		IL_0011: ldarg.0
		IL_0012: ldfld class ['Assembly-CSharp']FetchList2 MoveThisHere.FilteredStorageHaulingPoint::fetchList
		IL_0017: ldnull
		IL_0018: cgt.un
		IL_001a: stloc.s 4
		IL_001c: ldloc.s 4
		IL_001e: brfalse.s IL_003a

		IL_0020: nop
		IL_0021: ldarg.0
		IL_0022: ldfld class ['Assembly-CSharp']FetchList2 MoveThisHere.FilteredStorageHaulingPoint::fetchList
		IL_0027: ldstr ""
		IL_002c: callvirt instance void ['Assembly-CSharp']FetchList2::Cancel(string)
		IL_0031: nop
		IL_0032: ldarg.0
		IL_0033: ldnull
		IL_0034: stfld class ['Assembly-CSharp']FetchList2 MoveThisHere.FilteredStorageHaulingPoint::fetchList
		IL_0039: nop

		IL_003a: ldarg.0
		IL_003b: call instance float32 MoveThisHere.FilteredStorageHaulingPoint::GetMaxCapacityMinusStorageMargin()
		IL_0040: stloc.1
		IL_0041: ldarg.0
		IL_0042: call instance float32 MoveThisHere.FilteredStorageHaulingPoint::GetAmountStored()
		IL_0047: stloc.2
		IL_0048: ldc.r4 0.0
		IL_004d: ldloc.1
		IL_004e: ldloc.2
		IL_004f: sub
		IL_0050: call float32 [UnityEngine.CoreModule]UnityEngine.Mathf::Max(float32, float32)
		IL_0055: stloc.3
		IL_0056: ldloc.3
		IL_0057: ldc.r4 0.0
		IL_005c: cgt
		IL_005e: ldloc.0
		IL_005f: and
		IL_0060: brfalse.s IL_006a

		IL_0062: ldarg.0
		IL_0063: call instance bool MoveThisHere.FilteredStorageHaulingPoint::IsFunctional()
		IL_0068: br.s IL_006b

		IL_006a: ldc.i4.0

		IL_006b: stloc.s 5
		IL_006d: ldloc.s 5
		IL_006f: brfalse.s IL_00d8

		IL_0071: nop
		IL_0072: ldc.r4 0.0
		IL_0077: ldarg.0
		IL_0078: call instance float32 MoveThisHere.FilteredStorageHaulingPoint::GetMaxCapacity()
		IL_007d: ldloc.2
		IL_007e: sub
		IL_007f: call float32 [UnityEngine.CoreModule]UnityEngine.Mathf::Max(float32, float32)
		IL_0084: stloc.3
		IL_0085: ldarg.0
		IL_0086: ldarg.0
		IL_0087: ldfld class ['Assembly-CSharp']Storage MoveThisHere.FilteredStorageHaulingPoint::'storage'
		IL_008c: ldarg.0
		IL_008d: ldfld class ['Assembly-CSharp']ChoreType MoveThisHere.FilteredStorageHaulingPoint::choreType
		IL_0092: newobj instance void ['Assembly-CSharp']FetchList2::.ctor(class ['Assembly-CSharp']Storage, class ['Assembly-CSharp']ChoreType)
		IL_0097: stfld class ['Assembly-CSharp']FetchList2 MoveThisHere.FilteredStorageHaulingPoint::fetchList
		IL_009c: ldarg.0
		IL_009d: ldfld class ['Assembly-CSharp']FetchList2 MoveThisHere.FilteredStorageHaulingPoint::fetchList
		IL_00a2: ldc.i4.0
		IL_00a3: callvirt instance void ['Assembly-CSharp']FetchList2::set_ShowStatusItem(bool)
		IL_00a8: nop
		IL_00a9: ldarg.0
		IL_00aa: ldfld class ['Assembly-CSharp']FetchList2 MoveThisHere.FilteredStorageHaulingPoint::fetchList
		IL_00af: ldarg.1
		IL_00b0: ldarg.0
		IL_00b1: ldfld valuetype ['Assembly-CSharp-firstpass']Tag[] MoveThisHere.FilteredStorageHaulingPoint::forbiddenTags
		IL_00b6: ldloc.3
		IL_00b7: ldc.i4.1
		IL_00b8: callvirt instance void ['Assembly-CSharp']FetchList2::Add(class [System.Core]System.Collections.Generic.HashSet`1<valuetype ['Assembly-CSharp-firstpass']Tag>, valuetype ['Assembly-CSharp-firstpass']Tag[], float32, valuetype ['Assembly-CSharp']Operational/State)
		IL_00bd: nop
		IL_00be: ldarg.0
		IL_00bf: ldfld class ['Assembly-CSharp']FetchList2 MoveThisHere.FilteredStorageHaulingPoint::fetchList
		IL_00c4: ldarg.0
		IL_00c5: ldftn instance void MoveThisHere.FilteredStorageHaulingPoint::OnFetchComplete()
		IL_00cb: newobj instance void [mscorlib]System.Action::.ctor(object, native int)
		IL_00d0: ldc.i4.0
		IL_00d1: callvirt instance void ['Assembly-CSharp']FetchList2::Submit(class [mscorlib]System.Action, bool)
		IL_00d6: nop
		IL_00d7: nop

		IL_00d8: ret
	} // end of method FilteredStorageHaulingPoint::OnFilterChanged

	.method public hidebysig 
		instance void SetLogicMeter (
			bool on
		) cil managed 
	{
		// Method begins at RVA 0x2d38
		// Header size: 12
		// Code size: 44 (0x2c)
		.maxstack 2
		.locals init (
			[0] bool
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldfld class ['Assembly-CSharp']MeterController MoveThisHere.FilteredStorageHaulingPoint::logicMeter
		IL_0007: ldnull
		IL_0008: cgt.un
		IL_000a: stloc.0
		IL_000b: ldloc.0
		IL_000c: brfalse.s IL_002b

		IL_000e: nop
		IL_000f: ldarg.0
		IL_0010: ldfld class ['Assembly-CSharp']MeterController MoveThisHere.FilteredStorageHaulingPoint::logicMeter
		IL_0015: ldarg.1
		IL_0016: brtrue.s IL_001f

		IL_0018: ldc.r4 0.0
		IL_001d: br.s IL_0024

		IL_001f: ldc.r4 1

		IL_0024: callvirt instance void ['Assembly-CSharp']MeterController::SetPositionPercent(float32)
		IL_0029: nop
		IL_002a: nop

		IL_002b: ret
	} // end of method FilteredStorageHaulingPoint::SetLogicMeter

	.method private hidebysig specialname rtspecialname static 
		void .cctor () cil managed 
	{
		// Method begins at RVA 0x2d70
		// Header size: 1
		// Code size: 16 (0x10)
		.maxstack 8

		IL_0000: ldstr "FULL"
		IL_0005: call valuetype ['Assembly-CSharp-firstpass']HashedString ['Assembly-CSharp-firstpass']HashedString::op_Implicit(string)
		IL_000a: stsfld valuetype ['Assembly-CSharp-firstpass']HashedString MoveThisHere.FilteredStorageHaulingPoint::FULL_PORT_ID
		IL_000f: ret
	} // end of method FilteredStorageHaulingPoint::.cctor

} // end of class MoveThisHere.FilteredStorageHaulingPoint

.class public auto ansi beforefieldinit MoveThisHere.HaulingPointConfig
	extends ['Assembly-CSharp']IBuildingConfig
{
	// Fields
	.field public static literal string Id = "HaulingPoint"
	.field public static literal string DisplayName = "Hauling Point"
	.field public static literal string Description = "Relocate selected items here, then deconstruct to drop them on the ground."
	.field public static literal string Effect = "A temporary designation to bring items to a specific place."
	.field public static literal string DeconstructButtonText = "Remove"
	.field public static literal string DeconstructButtonTooltip = "Remove this hauling point and drop all items here"
	.field public static literal string SelfDestructButtonText = "Enable Auto-Drop"
	.field public static literal string SelfDestructButtonTooltip = "When enabled, automatically remove hauling point and drop items when storage is full"
	.field public static literal string SelfDestructButtonCancelText = "Disable Auto-Drop"
	.field public static literal string SelfDestructButtonCancelTooltip = "Cancel automatic emptying when full"
	.field public static literal string SpillButtonText = "Enable Auto-Spill"
	.field public static literal string SpillButtonTooltip = "When enabled, automatically spill liquids and gasses instead of dropping bottles when hauling point is removed"
	.field public static literal string SpillButtonCancelText = "Disable Auto-Spill"
	.field public static literal string SpillButtonCancelTooltip = "Drop bottles of liquids and gasses rather than spilling into the world"

	// Methods
	.method public hidebysig virtual 
		instance class ['Assembly-CSharp']BuildingDef CreateBuildingDef () cil managed 
	{
		// Method begins at RVA 0x2d84
		// Header size: 12
		// Code size: 120 (0x78)
		.maxstack 13
		.locals init (
			[0] class ['Assembly-CSharp']BuildingDef,
			[1] valuetype ['Assembly-CSharp']EffectorValues,
			[2] class ['Assembly-CSharp']BuildingDef
		)

		IL_0000: nop
		IL_0001: ldstr "HaulingPoint"
		IL_0006: ldc.i4.1
		IL_0007: ldc.i4.1
		IL_0008: ldstr "haulingpoint_kanim"
		IL_000d: ldc.i4.s 30
		IL_000f: ldc.r4 3
		IL_0014: ldc.i4.1
		IL_0015: newarr [mscorlib]System.Single
		IL_001a: dup
		IL_001b: ldc.i4.0
		IL_001c: ldc.r4 1
		IL_0021: stelem.r4
		IL_0022: ldsfld string[] ['Assembly-CSharp']TUNING.MATERIALS::ANY_BUILDABLE
		IL_0027: ldc.r4 9999
		IL_002c: ldc.i4.0
		IL_002d: ldsfld valuetype ['Assembly-CSharp']EffectorValues ['Assembly-CSharp']TUNING.NOISE_POLLUTION::NONE
		IL_0032: stloc.1
		IL_0033: ldsfld valuetype ['Assembly-CSharp']EffectorValues ['Assembly-CSharp']TUNING.BUILDINGS/DECOR/PENALTY::TIER1
		IL_0038: ldloc.1
		IL_0039: ldc.r4 0.2
		IL_003e: call class ['Assembly-CSharp']BuildingDef ['Assembly-CSharp']BuildingTemplates::CreateBuildingDef(string, int32, int32, string, int32, float32, float32[], string[], float32, valuetype ['Assembly-CSharp']BuildLocationRule, valuetype ['Assembly-CSharp']EffectorValues, valuetype ['Assembly-CSharp']EffectorValues, float32)
		IL_0043: stloc.0
		IL_0044: ldloc.0
		IL_0045: ldc.i4.0
		IL_0046: stfld bool ['Assembly-CSharp']BuildingDef::Floodable
		IL_004b: ldloc.0
		IL_004c: ldstr "Metal"
		IL_0051: stfld string ['Assembly-CSharp']BuildingDef::AudioCategory
		IL_0056: ldloc.0
		IL_0057: ldc.i4.0
		IL_0058: stfld bool ['Assembly-CSharp']BuildingDef::Overheatable
		IL_005d: ldloc.0
		IL_005e: ldc.i4.0
		IL_005f: stfld bool ['Assembly-CSharp']BuildingDef::Repairable
		IL_0064: ldloc.0
		IL_0065: ldc.i4.0
		IL_0066: stfld bool ['Assembly-CSharp']BuildingDef::Disinfectable
		IL_006b: ldloc.0
		IL_006c: ldc.i4.1
		IL_006d: stfld bool ['Assembly-CSharp']BuildingDef::Invincible
		IL_0072: ldloc.0
		IL_0073: stloc.2
		IL_0074: br.s IL_0076

		IL_0076: ldloc.2
		IL_0077: ret
	} // end of method HaulingPointConfig::CreateBuildingDef

	.method public hidebysig virtual 
		instance void ConfigureBuildingTemplate (
			class [UnityEngine.CoreModule]UnityEngine.GameObject go,
			valuetype ['Assembly-CSharp-firstpass']Tag prefab_tag
		) cil managed 
	{
		// Method begins at RVA 0x2e08
		// Header size: 12
		// Code size: 195 (0xc3)
		.maxstack 4
		.locals init (
			[0] class ['Assembly-CSharp']Storage
		)

		IL_0000: nop
		IL_0001: call class ['Assembly-CSharp']SoundEventVolumeCache ['Assembly-CSharp']SoundEventVolumeCache::get_instance()
		IL_0006: ldstr "storagelocker_kanim"
		IL_000b: ldstr "StorageLocker_Hit_metallic_low"
		IL_0010: ldsfld valuetype ['Assembly-CSharp']EffectorValues ['Assembly-CSharp']TUNING.NOISE_POLLUTION/NOISY::TIER1
		IL_0015: callvirt instance void ['Assembly-CSharp']SoundEventVolumeCache::AddVolume(string, string, valuetype ['Assembly-CSharp']EffectorValues)
		IL_001a: nop
		IL_001b: ldarg.1
		IL_001c: call void ['Assembly-CSharp']Prioritizable::AddRef(class [UnityEngine.CoreModule]UnityEngine.GameObject)
		IL_0021: nop
		IL_0022: ldarg.1
		IL_0023: call !!0 ['Assembly-CSharp']EntityTemplateExtensions::AddOrGet<class ['Assembly-CSharp']Storage>(class [UnityEngine.CoreModule]UnityEngine.GameObject)
		IL_0028: stloc.0
		IL_0029: ldloc.0
		IL_002a: ldc.i4.1
		IL_002b: stfld bool ['Assembly-CSharp']Storage::showInUI
		IL_0030: ldloc.0
		IL_0031: ldc.i4.0
		IL_0032: stfld bool ['Assembly-CSharp']Storage::allowItemRemoval
		IL_0037: ldloc.0
		IL_0038: ldc.i4.1
		IL_0039: stfld bool ['Assembly-CSharp']Storage::showDescriptor
		IL_003e: ldloc.0
		IL_003f: ldsfld class [mscorlib]System.Collections.Generic.List`1<valuetype ['Assembly-CSharp-firstpass']Tag> ['Assembly-CSharp']TUNING.STORAGEFILTERS::NOT_EDIBLE_SOLIDS
		IL_0044: ldsfld class [mscorlib]System.Collections.Generic.List`1<valuetype ['Assembly-CSharp-firstpass']Tag> ['Assembly-CSharp']TUNING.STORAGEFILTERS::FOOD
		IL_0049: call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> [System.Core]System.Linq.Enumerable::Concat<valuetype ['Assembly-CSharp-firstpass']Tag>(class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
		IL_004e: ldsfld class [mscorlib]System.Collections.Generic.List`1<valuetype ['Assembly-CSharp-firstpass']Tag> ['Assembly-CSharp']TUNING.STORAGEFILTERS::LIQUIDS
		IL_0053: call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> [System.Core]System.Linq.Enumerable::Concat<valuetype ['Assembly-CSharp-firstpass']Tag>(class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
		IL_0058: ldsfld class [mscorlib]System.Collections.Generic.List`1<valuetype ['Assembly-CSharp-firstpass']Tag> ['Assembly-CSharp']TUNING.STORAGEFILTERS::GASES
		IL_005d: call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> [System.Core]System.Linq.Enumerable::Concat<valuetype ['Assembly-CSharp-firstpass']Tag>(class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
		IL_0062: call class [mscorlib]System.Collections.Generic.List`1<!!0> [System.Core]System.Linq.Enumerable::ToList<valuetype ['Assembly-CSharp-firstpass']Tag>(class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
		IL_0067: stfld class [mscorlib]System.Collections.Generic.List`1<valuetype ['Assembly-CSharp-firstpass']Tag> ['Assembly-CSharp']Storage::storageFilters
		IL_006c: ldloc.0
		IL_006d: ldc.r4 0.0
		IL_0072: stfld float32 ['Assembly-CSharp']Storage::storageFullMargin
		IL_0077: ldloc.0
		IL_0078: ldc.i4.1
		IL_0079: stfld valuetype ['Assembly-CSharp']Storage/FetchCategory ['Assembly-CSharp']Storage::fetchCategory
		IL_007e: ldloc.0
		IL_007f: ldc.i4.1
		IL_0080: stfld bool ['Assembly-CSharp']Storage::showCapacityStatusItem
		IL_0085: ldloc.0
		IL_0086: ldc.i4.1
		IL_0087: stfld bool ['Assembly-CSharp']Storage::showCapacityAsMainStatus
		IL_008c: ldarg.1
		IL_008d: call !!0 ['Assembly-CSharp']EntityTemplateExtensions::AddOrGet<class MoveThisHere.HaulingPoint>(class [UnityEngine.CoreModule]UnityEngine.GameObject)
		IL_0092: ldc.r4 20000
		IL_0097: stfld float32 MoveThisHere.HaulingPoint::totalMaxCapacity
		IL_009c: ldarg.1
		IL_009d: call !!0 ['Assembly-CSharp']EntityTemplateExtensions::AddOrGetDef<class ['Assembly-CSharp']RocketUsageRestriction/Def>(class [UnityEngine.CoreModule]UnityEngine.GameObject)
		IL_00a2: pop
		IL_00a3: ldarg.1
		IL_00a4: call !!0 ['Assembly-CSharp']EntityTemplateExtensions::AddOrGet<class ['Assembly-CSharp']Reconstructable>(class [UnityEngine.CoreModule]UnityEngine.GameObject)
		IL_00a9: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_00ae: nop
		IL_00af: ldarg.1
		IL_00b0: call !!0 ['Assembly-CSharp']EntityTemplateExtensions::AddOrGet<class ['Assembly-CSharp']Deconstructable>(class [UnityEngine.CoreModule]UnityEngine.GameObject)
		IL_00b5: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_00ba: nop
		IL_00bb: ldarg.1
		IL_00bc: call !!0 ['Assembly-CSharp']EntityTemplateExtensions::AddOrGet<class MoveThisHere.DeconstructableHaulingPoint>(class [UnityEngine.CoreModule]UnityEngine.GameObject)
		IL_00c1: pop
		IL_00c2: ret
	} // end of method HaulingPointConfig::ConfigureBuildingTemplate

	.method public hidebysig virtual 
		instance void DoPostConfigureComplete (
			class [UnityEngine.CoreModule]UnityEngine.GameObject go
		) cil managed 
	{
		// Method begins at RVA 0x2ed7
		// Header size: 1
		// Code size: 9 (0x9)
		.maxstack 8

		IL_0000: nop
		IL_0001: ldarg.1
		IL_0002: call !!0 ['Assembly-CSharp']EntityTemplateExtensions::AddOrGetDef<class ['Assembly-CSharp']StorageController/Def>(class [UnityEngine.CoreModule]UnityEngine.GameObject)
		IL_0007: pop
		IL_0008: ret
	} // end of method HaulingPointConfig::DoPostConfigureComplete

	.method public hidebysig specialname rtspecialname 
		instance void .ctor () cil managed 
	{
		// Method begins at RVA 0x2ee1
		// Header size: 1
		// Code size: 8 (0x8)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance void ['Assembly-CSharp']IBuildingConfig::.ctor()
		IL_0006: nop
		IL_0007: ret
	} // end of method HaulingPointConfig::.ctor

} // end of class MoveThisHere.HaulingPointConfig

.class public auto ansi beforefieldinit MoveThisHere.MoveThisHere_Patch
	extends ['Assembly-CSharp']KMod.UserMod2
{
	// Nested Types
	.class nested public auto ansi abstract sealed beforefieldinit MoveThisHerePatches
		extends [mscorlib]System.Object
	{
		// Nested Types
		.class nested public auto ansi abstract sealed beforefieldinit GeneratedBuildings_LoadGeneratedBuildings_Patch
			extends [mscorlib]System.Object
		{
			.custom instance void ['0Harmony']HarmonyLib.HarmonyPatch::.ctor(class [mscorlib]System.Type) = (
				01 00 5a 47 65 6e 65 72 61 74 65 64 42 75 69 6c
				64 69 6e 67 73 2c 20 41 73 73 65 6d 62 6c 79 2d
				43 53 68 61 72 70 2c 20 56 65 72 73 69 6f 6e 3d
				30 2e 30 2e 30 2e 30 2c 20 43 75 6c 74 75 72 65
				3d 6e 65 75 74 72 61 6c 2c 20 50 75 62 6c 69 63
				4b 65 79 54 6f 6b 65 6e 3d 6e 75 6c 6c 00 00
			)
			.custom instance void ['0Harmony']HarmonyLib.HarmonyPatch::.ctor(string) = (
				01 00 16 4c 6f 61 64 47 65 6e 65 72 61 74 65 64
				42 75 69 6c 64 69 6e 67 73 00 00
			)
			// Methods
			.method public hidebysig static 
				void Prefix () cil managed 
			{
				// Method begins at RVA 0x3132
				// Header size: 1
				// Code size: 59 (0x3b)
				.maxstack 8

				IL_0000: nop
				IL_0001: ldstr "HaulingPoint"
				IL_0006: ldstr "Hauling Point"
				IL_000b: ldstr "Relocate selected items here, then deconstruct to drop them on the ground."
				IL_0010: ldstr "A temporary designation to bring items to a specific place."
				IL_0015: call void MoveThisHere.Utils::AddBuildingStrings(string, string, string, string)
				IL_001a: nop
				IL_001b: ldstr "Base"
				IL_0020: call valuetype ['Assembly-CSharp-firstpass']HashedString ['Assembly-CSharp-firstpass']HashedString::op_Implicit(string)
				IL_0025: ldstr "storage"
				IL_002a: ldstr "HaulingPoint"
				IL_002f: ldstr "StorageLocker"
				IL_0034: call void MoveThisHere.Utils::AddPlan(valuetype ['Assembly-CSharp-firstpass']HashedString, string, string, string)
				IL_0039: nop
				IL_003a: ret
			} // end of method GeneratedBuildings_LoadGeneratedBuildings_Patch::Prefix

		} // end of class GeneratedBuildings_LoadGeneratedBuildings_Patch

		.class nested public auto ansi abstract sealed beforefieldinit ProductInfoScreen_SetMaterials_Patch
			extends [mscorlib]System.Object
		{
			.custom instance void ['0Harmony']HarmonyLib.HarmonyPatch::.ctor(class [mscorlib]System.Type) = (
				01 00 59 50 72 6f 64 75 63 74 49 6e 66 6f 53 63
				72 65 65 6e 2c 20 41 73 73 65 6d 62 6c 79 2d 43
				53 68 61 72 70 2c 20 56 65 72 73 69 6f 6e 3d 30
				2e 30 2e 30 2e 30 2c 20 43 75 6c 74 75 72 65 3d
				6e 65 75 74 72 61 6c 2c 20 50 75 62 6c 69 63 4b
				65 79 54 6f 6b 65 6e 3d 6e 75 6c 6c 00 00
			)
			.custom instance void ['0Harmony']HarmonyLib.HarmonyPatch::.ctor(string) = (
				01 00 0c 53 65 74 4d 61 74 65 72 69 61 6c 73 00 00
			)
			// Methods
			.method public hidebysig static 
				void Postfix (
					class ['Assembly-CSharp']BuildingDef def,
					class ['Assembly-CSharp']ProductInfoScreen& __instance
				) cil managed 
			{
				// Method begins at RVA 0x3170
				// Header size: 12
				// Code size: 43 (0x2b)
				.maxstack 2
				.locals init (
					[0] bool
				)

				IL_0000: nop
				IL_0001: ldarg.0
				IL_0002: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
				IL_0007: ldstr "HaulingPoint"
				IL_000c: call bool [mscorlib]System.String::op_Equality(string, string)
				IL_0011: stloc.0
				IL_0012: ldloc.0
				IL_0013: brfalse.s IL_002a

				IL_0015: nop
				IL_0016: ldarg.1
				IL_0017: ldind.ref
				IL_0018: ldfld class ['Assembly-CSharp']MaterialSelectionPanel ['Assembly-CSharp']ProductInfoScreen::materialSelectionPanel
				IL_001d: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
				IL_0022: ldc.i4.0
				IL_0023: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
				IL_0028: nop
				IL_0029: nop

				IL_002a: ret
			} // end of method ProductInfoScreen_SetMaterials_Patch::Postfix

		} // end of class ProductInfoScreen_SetMaterials_Patch

		.class nested public auto ansi abstract sealed beforefieldinit ResourceRemainingDisplayScreen_Patch
			extends [mscorlib]System.Object
		{
			.custom instance void ['0Harmony']HarmonyLib.HarmonyPatch::.ctor(class [mscorlib]System.Type) = (
				01 00 66 52 65 73 6f 75 72 63 65 52 65 6d 61 69
				6e 69 6e 67 44 69 73 70 6c 61 79 53 63 72 65 65
				6e 2c 20 41 73 73 65 6d 62 6c 79 2d 43 53 68 61
				72 70 2c 20 56 65 72 73 69 6f 6e 3d 30 2e 30 2e
				30 2e 30 2c 20 43 75 6c 74 75 72 65 3d 6e 65 75
				74 72 61 6c 2c 20 50 75 62 6c 69 63 4b 65 79 54
				6f 6b 65 6e 3d 6e 75 6c 6c 00 00
			)
			.custom instance void ['0Harmony']HarmonyLib.HarmonyPatch::.ctor(string) = (
				01 00 09 47 65 74 53 74 72 69 6e 67 00 00
			)
			// Methods
			.method public hidebysig static 
				string Postfix (
					string __result,
					class ['Assembly-CSharp']Recipe ___currentRecipe
				) cil managed 
			{
				// Method begins at RVA 0x31a8
				// Header size: 12
				// Code size: 80 (0x50)
				.maxstack 2
				.locals init (
					[0] bool,
					[1] bool,
					[2] string
				)

				IL_0000: nop
				IL_0001: ldarg.1
				IL_0002: ldfld class [mscorlib]System.Collections.Generic.List`1<class ['Assembly-CSharp']Recipe/Ingredient> ['Assembly-CSharp']Recipe::Ingredients
				IL_0007: ldc.i4.0
				IL_0008: callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class ['Assembly-CSharp']Recipe/Ingredient>::get_Item(int32)
				IL_000d: ldfld float32 ['Assembly-CSharp']Recipe/Ingredient::amount
				IL_0012: ldc.r4 1
				IL_0017: ceq
				IL_0019: stloc.0
				IL_001a: ldloc.0
				IL_001b: brfalse.s IL_004a

				IL_001d: nop
				IL_001e: ldsfld class ['Assembly-CSharp']BuildTool ['Assembly-CSharp']BuildTool::Instance
				IL_0023: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponent<class ['Assembly-CSharp']BuildToolHoverTextCard>()
				IL_0028: ldfld class ['Assembly-CSharp']BuildingDef ['Assembly-CSharp']BuildToolHoverTextCard::currentDef
				IL_002d: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
				IL_0032: ldstr "HaulingPoint"
				IL_0037: call bool [mscorlib]System.String::op_Equality(string, string)
				IL_003c: stloc.1
				IL_003d: ldloc.1
				IL_003e: brfalse.s IL_0049

				IL_0040: nop
				IL_0041: ldstr "No resources required"
				IL_0046: starg.s __result
				IL_0048: nop

				IL_0049: nop

				IL_004a: ldarg.0
				IL_004b: stloc.2
				IL_004c: br.s IL_004e

				IL_004e: ldloc.2
				IL_004f: ret
			} // end of method ResourceRemainingDisplayScreen_Patch::Postfix

		} // end of class ResourceRemainingDisplayScreen_Patch

		.class nested public auto ansi abstract sealed beforefieldinit BuildingDef_Instantiate_Patch
			extends [mscorlib]System.Object
		{
			.custom instance void ['0Harmony']HarmonyLib.HarmonyPatch::.ctor(class [mscorlib]System.Type) = (
				01 00 53 42 75 69 6c 64 69 6e 67 44 65 66 2c 20
				41 73 73 65 6d 62 6c 79 2d 43 53 68 61 72 70 2c
				20 56 65 72 73 69 6f 6e 3d 30 2e 30 2e 30 2e 30
				2c 20 43 75 6c 74 75 72 65 3d 6e 65 75 74 72 61
				6c 2c 20 50 75 62 6c 69 63 4b 65 79 54 6f 6b 65
				6e 3d 6e 75 6c 6c 00 00
			)
			.custom instance void ['0Harmony']HarmonyLib.HarmonyPatch::.ctor(string) = (
				01 00 0b 49 6e 73 74 61 6e 74 69 61 74 65 00 00
			)
			// Methods
			.method public hidebysig static 
				bool Prefix (
					valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 pos,
					valuetype ['Assembly-CSharp']Orientation orientation,
					class [mscorlib]System.Collections.Generic.IList`1<valuetype ['Assembly-CSharp-firstpass']Tag> selected_elements,
					int32 layer,
					class ['Assembly-CSharp']BuildingDef __instance,
					class [UnityEngine.CoreModule]UnityEngine.GameObject& __result
				) cil managed 
			{
				// Method begins at RVA 0x3204
				// Header size: 12
				// Code size: 88 (0x58)
				.maxstack 8
				.locals init (
					[0] class ['Assembly-CSharp']BuildingDef,
					[1] bool,
					[2] bool
				)

				IL_0000: nop
				IL_0001: ldarg.s __instance
				IL_0003: stloc.0
				IL_0004: ldarg.s __instance
				IL_0006: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
				IL_000b: ldstr "HaulingPoint"
				IL_0010: call bool [mscorlib]System.String::op_Inequality(string, string)
				IL_0015: stloc.1
				IL_0016: ldloc.1
				IL_0017: brfalse.s IL_001e

				IL_0019: nop
				IL_001a: ldc.i4.1
				IL_001b: stloc.2
				IL_001c: br.s IL_0056

				IL_001e: nop
				IL_001f: ldarg.2
				IL_0020: ldc.i4.0
				IL_0021: ldstr "Vacuum"
				IL_0026: call valuetype ['Assembly-CSharp-firstpass']Tag ['Assembly-CSharp-firstpass']TagManager::Create(string)
				IL_002b: callvirt instance void class [mscorlib]System.Collections.Generic.IList`1<valuetype ['Assembly-CSharp-firstpass']Tag>::set_Item(int32, !0)
				IL_0030: nop
				IL_0031: ldarg.s __instance
				IL_0033: ldarg.0
				IL_0034: call int32 ['Assembly-CSharp']Grid::PosToCell(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
				IL_0039: ldarg.1
				IL_003a: ldnull
				IL_003b: ldarg.2
				IL_003c: ldc.r4 293.15
				IL_0041: ldc.i4.0
				IL_0042: ldsfld class ['Assembly-CSharp']GameClock ['Assembly-CSharp']GameClock::Instance
				IL_0047: callvirt instance float32 ['Assembly-CSharp']GameClock::GetTime()
				IL_004c: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject ['Assembly-CSharp']BuildingDef::Build(int32, valuetype ['Assembly-CSharp']Orientation, class ['Assembly-CSharp']Storage, class [mscorlib]System.Collections.Generic.IList`1<valuetype ['Assembly-CSharp-firstpass']Tag>, float32, bool, float32)
				IL_0051: pop
				IL_0052: ldc.i4.0
				IL_0053: stloc.2
				IL_0054: br.s IL_0056

				IL_0056: ldloc.2
				IL_0057: ret
			} // end of method BuildingDef_Instantiate_Patch::Prefix

		} // end of class BuildingDef_Instantiate_Patch


	} // end of class MoveThisHerePatches


	// Methods
	.method public hidebysig specialname rtspecialname 
		instance void .ctor () cil managed 
	{
		// Method begins at RVA 0x2eea
		// Header size: 1
		// Code size: 8 (0x8)
		.maxstack 8

		IL_0000: ldarg.0
		IL_0001: call instance void ['Assembly-CSharp']KMod.UserMod2::.ctor()
		IL_0006: nop
		IL_0007: ret
	} // end of method MoveThisHere_Patch::.ctor

} // end of class MoveThisHere.MoveThisHere_Patch

.class public auto ansi abstract sealed beforefieldinit MoveThisHere.Utils
	extends [mscorlib]System.Object
{
	// Methods
	.method public hidebysig static 
		void AddBuildingStrings (
			string buildingId,
			string name,
			string description,
			string effect
		) cil managed 
	{
		// Method begins at RVA 0x2ef4
		// Header size: 12
		// Code size: 128 (0x80)
		.maxstack 6

		IL_0000: nop
		IL_0001: ldc.i4.2
		IL_0002: newarr [mscorlib]System.String
		IL_0007: dup
		IL_0008: ldc.i4.0
		IL_0009: ldstr "STRINGS.BUILDINGS.PREFABS."
		IL_000e: ldarg.0
		IL_000f: callvirt instance string [mscorlib]System.String::ToUpperInvariant()
		IL_0014: ldstr ".NAME"
		IL_0019: call string [mscorlib]System.String::Concat(string, string, string)
		IL_001e: stelem.ref
		IL_001f: dup
		IL_0020: ldc.i4.1
		IL_0021: ldarg.1
		IL_0022: ldarg.0
		IL_0023: call string ['Assembly-CSharp']STRINGS.UI::FormatAsLink(string, string)
		IL_0028: stelem.ref
		IL_0029: call void ['Assembly-CSharp-firstpass']Strings::Add(string[])
		IL_002e: nop
		IL_002f: ldc.i4.2
		IL_0030: newarr [mscorlib]System.String
		IL_0035: dup
		IL_0036: ldc.i4.0
		IL_0037: ldstr "STRINGS.BUILDINGS.PREFABS."
		IL_003c: ldarg.0
		IL_003d: callvirt instance string [mscorlib]System.String::ToUpperInvariant()
		IL_0042: ldstr ".DESC"
		IL_0047: call string [mscorlib]System.String::Concat(string, string, string)
		IL_004c: stelem.ref
		IL_004d: dup
		IL_004e: ldc.i4.1
		IL_004f: ldarg.2
		IL_0050: stelem.ref
		IL_0051: call void ['Assembly-CSharp-firstpass']Strings::Add(string[])
		IL_0056: nop
		IL_0057: ldc.i4.2
		IL_0058: newarr [mscorlib]System.String
		IL_005d: dup
		IL_005e: ldc.i4.0
		IL_005f: ldstr "STRINGS.BUILDINGS.PREFABS."
		IL_0064: ldarg.0
		IL_0065: callvirt instance string [mscorlib]System.String::ToUpperInvariant()
		IL_006a: ldstr ".EFFECT"
		IL_006f: call string [mscorlib]System.String::Concat(string, string, string)
		IL_0074: stelem.ref
		IL_0075: dup
		IL_0076: ldc.i4.1
		IL_0077: ldarg.3
		IL_0078: stelem.ref
		IL_0079: call void ['Assembly-CSharp-firstpass']Strings::Add(string[])
		IL_007e: nop
		IL_007f: ret
	} // end of method Utils::AddBuildingStrings

	.method public hidebysig static 
		void AddPlan (
			valuetype ['Assembly-CSharp-firstpass']HashedString category,
			string subcategory,
			string idBuilding,
			[opt] string addAfter
		) cil managed 
	{
		.param [4] = nullref
		// Method begins at RVA 0x2f80
		// Header size: 12
		// Code size: 140 (0x8c)
		.maxstack 4
		.locals init (
			[0] valuetype ['Assembly-CSharp-firstpass']HashedString,
			[1] valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<valuetype ['Assembly-CSharp']PlanScreen/PlanInfo>,
			[2] valuetype ['Assembly-CSharp']PlanScreen/PlanInfo,
			[3] bool
		)

		IL_0000: nop
		IL_0001: ldstr "Adding "
		IL_0006: ldarg.2
		IL_0007: ldstr " to category "
		IL_000c: ldarg.0
		IL_000d: stloc.0
		IL_000e: ldloca.s 0
		IL_0010: constrained. ['Assembly-CSharp-firstpass']HashedString
		IL_0016: callvirt instance string [mscorlib]System.Object::ToString()
		IL_001b: call string [mscorlib]System.String::Concat(string, string, string, string)
		IL_0020: call void ['Assembly-CSharp-firstpass']Debug::Log(object)
		IL_0025: nop
		IL_0026: nop
		IL_0027: ldsfld class [mscorlib]System.Collections.Generic.List`1<valuetype ['Assembly-CSharp']PlanScreen/PlanInfo> ['Assembly-CSharp']TUNING.BUILDINGS::PLANORDER
		IL_002c: callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<valuetype ['Assembly-CSharp']PlanScreen/PlanInfo>::GetEnumerator()
		IL_0031: stloc.1
		.try
		{
			IL_0032: br.s IL_005b
			// loop start (head: IL_005b)
				IL_0034: ldloca.s 1
				IL_0036: call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<valuetype ['Assembly-CSharp']PlanScreen/PlanInfo>::get_Current()
				IL_003b: stloc.2
				IL_003c: nop
				IL_003d: ldloc.2
				IL_003e: ldfld valuetype ['Assembly-CSharp-firstpass']HashedString ['Assembly-CSharp']PlanScreen/PlanInfo::category
				IL_0043: ldarg.0
				IL_0044: call bool ['Assembly-CSharp-firstpass']HashedString::op_Equality(valuetype ['Assembly-CSharp-firstpass']HashedString, valuetype ['Assembly-CSharp-firstpass']HashedString)
				IL_0049: stloc.3
				IL_004a: ldloc.3
				IL_004b: brfalse.s IL_005a

				IL_004d: nop
				IL_004e: ldloc.2
				IL_004f: ldarg.1
				IL_0050: ldarg.2
				IL_0051: ldarg.3
				IL_0052: call void MoveThisHere.Utils::AddPlanToCategory(valuetype ['Assembly-CSharp']PlanScreen/PlanInfo, string, string, string)
				IL_0057: nop
				IL_0058: leave.s IL_008b

				IL_005a: nop

				IL_005b: ldloca.s 1
				IL_005d: call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<valuetype ['Assembly-CSharp']PlanScreen/PlanInfo>::MoveNext()
				IL_0062: brtrue.s IL_0034
			// end loop

			IL_0064: leave.s IL_0075
		} // end .try
		finally
		{
			IL_0066: ldloca.s 1
			IL_0068: constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<valuetype ['Assembly-CSharp']PlanScreen/PlanInfo>
			IL_006e: callvirt instance void [mscorlib]System.IDisposable::Dispose()
			IL_0073: nop
			IL_0074: endfinally
		} // end handler

		IL_0075: ldstr "Unknown build menu category: ${0}"
		IL_007a: ldarg.0
		IL_007b: box ['Assembly-CSharp-firstpass']HashedString
		IL_0080: call string [mscorlib]System.String::Format(string, object)
		IL_0085: call void ['Assembly-CSharp-firstpass']Debug::Log(object)
		IL_008a: nop

		IL_008b: ret
	} // end of method Utils::AddPlan

	.method private hidebysig static 
		void AddPlanToCategory (
			valuetype ['Assembly-CSharp']PlanScreen/PlanInfo menu,
			string subcategory,
			string idBuilding,
			[opt] string addAfter
		) cil managed 
	{
		.param [4] = nullref
		// Method begins at RVA 0x3028
		// Header size: 12
		// Code size: 169 (0xa9)
		.maxstack 4
		.locals init (
			[0] class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>>,
			[1] bool,
			[2] bool,
			[3] int32,
			[4] bool
		)

		IL_0000: nop
		IL_0001: ldarg.0
		IL_0002: ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>> ['Assembly-CSharp']PlanScreen/PlanInfo::buildingAndSubcategoryData
		IL_0007: stloc.0
		IL_0008: ldloc.0
		IL_0009: ldnull
		IL_000a: cgt.un
		IL_000c: stloc.1
		IL_000d: ldloc.1
		IL_000e: brfalse IL_00a8

		IL_0013: nop
		IL_0014: ldarg.3
		IL_0015: ldnull
		IL_0016: ceq
		IL_0018: stloc.2
		IL_0019: ldloc.2
		IL_001a: brfalse.s IL_002e

		IL_001c: nop
		IL_001d: ldloc.0
		IL_001e: ldarg.2
		IL_001f: ldarg.1
		IL_0020: newobj instance void valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::.ctor(!0, !1)
		IL_0025: callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>>::Add(!0)
		IL_002a: nop
		IL_002b: nop
		IL_002c: br.s IL_00a7

		IL_002e: nop
		IL_002f: ldloc.0
		IL_0030: ldarg.3
		IL_0031: ldarg.1
		IL_0032: newobj instance void valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::.ctor(!0, !1)
		IL_0037: callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>>::IndexOf(!0)
		IL_003c: stloc.3
		IL_003d: ldloc.3
		IL_003e: ldc.i4.m1
		IL_003f: ceq
		IL_0041: stloc.s 4
		IL_0043: ldloc.s 4
		IL_0045: brfalse.s IL_0095

		IL_0047: nop
		IL_0048: ldc.i4.7
		IL_0049: newarr [mscorlib]System.String
		IL_004e: dup
		IL_004f: ldc.i4.0
		IL_0050: ldstr "Could not find building "
		IL_0055: stelem.ref
		IL_0056: dup
		IL_0057: ldc.i4.1
		IL_0058: ldarg.1
		IL_0059: stelem.ref
		IL_005a: dup
		IL_005b: ldc.i4.2
		IL_005c: ldstr "/"
		IL_0061: stelem.ref
		IL_0062: dup
		IL_0063: ldc.i4.3
		IL_0064: ldarg.3
		IL_0065: stelem.ref
		IL_0066: dup
		IL_0067: ldc.i4.4
		IL_0068: ldstr " to add "
		IL_006d: stelem.ref
		IL_006e: dup
		IL_006f: ldc.i4.5
		IL_0070: ldarg.2
		IL_0071: stelem.ref
		IL_0072: dup
		IL_0073: ldc.i4.6
		IL_0074: ldstr " after. Adding at the end !"
		IL_0079: stelem.ref
		IL_007a: call string [mscorlib]System.String::Concat(string[])
		IL_007f: call void ['Assembly-CSharp-firstpass']Debug::Log(object)
		IL_0084: nop
		IL_0085: ldloc.0
		IL_0086: ldarg.2
		IL_0087: ldarg.1
		IL_0088: newobj instance void valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::.ctor(!0, !1)
		IL_008d: callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>>::Add(!0)
		IL_0092: nop
		IL_0093: br.s IL_00a8

		IL_0095: ldloc.0
		IL_0096: ldloc.3
		IL_0097: ldc.i4.1
		IL_0098: add
		IL_0099: ldarg.2
		IL_009a: ldarg.1
		IL_009b: newobj instance void valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::.ctor(!0, !1)
		IL_00a0: callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>>::Insert(int32, !0)
		IL_00a5: nop
		IL_00a6: nop

		IL_00a7: nop

		IL_00a8: ret
	} // end of method Utils::AddPlanToCategory

} // end of class MoveThisHere.Utils

