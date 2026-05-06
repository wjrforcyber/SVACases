# SVACases

**[WIP]**

This is a hands-on SVA tutorial.

I extracted some concepts from Chapter 14 **SystemVerilog Assertions** of Ashok B. Mehta's **Introduction to SystemVerilog**. With the help of GLM 5.1, I generated simple cases for each concept, so you can grab a cup of coffee, run them, and test them within minutes using JasperGold.

Each case is designed to have one assertion that passes and one that fails.

## JasperGold usage

> [!NOTE]
> Here we specifically target SVA. To avoid license issues, there are no screenshots or logs. The Cadence JasperGold version used to test these cases is `2022.12`.

> [!TIP]
> For Mac users, if `ssh -X/Y` forwarding GUI from a remote server fails, you might want to consider `xquartz` — it helped in my case.

For a simple use case, each test case includes a Tcl script. By default, it launches a GUI, and you can check the waveform of CEX on assertions. To disable the GUI, simply use the parameter `-no_gui`.
