# 41mux

## Pre-Requisites
iverilog, gtkwave (optional)

## Implementation

A 4:1 Mux (4 is to 1 Multiplexer) outputs 1 "selected line" out of the 4 "given lines" using selection lines provided to the mux.

$$
\begin{aligned}
&Y = \overline{S_1}\cdot\overline{S_0}\cdot A + \overline{S_1}\cdot S_0\cdot B + S_1\cdot\overline{S_0}\cdot C + S_1\cdot S_0\cdot D
\end{aligned}
$$

Truth table for 4:1 Mux is given below

|a|b|c|d|s1|s0|y|
|-|-|-|-|-|-|-|
|0|0|0|0|0|0|0|
|0|0|0|0|0|1|0|
|0|0|0|0|1|0|0|
|0|0|0|0|1|1|0|
|0|0|0|1|0|0|0|
|0|0|0|1|0|1|0|
|0|0|0|1|1|0|0|
|0|0|0|1|1|1|1|
|0|0|1|0|0|0|0|
|0|0|1|0|0|1|0|
|0|0|1|0|1|0|1|
|0|0|1|0|1|1|0|
|0|0|1|1|0|0|0|
|0|0|1|1|0|1|0|
|0|0|1|1|1|0|1|
|0|0|1|1|1|1|1|
|0|1|0|0|0|0|0|
|0|1|0|0|0|1|1|
|0|1|0|0|1|0|0|
|0|1|0|0|1|1|0|
|0|1|0|1|0|0|0|
|0|1|0|1|0|1|1|
|0|1|0|1|1|0|0|
|0|1|0|1|1|1|1|
|0|1|1|0|0|0|0|
|0|1|1|0|0|1|1|
|0|1|1|0|1|0|1|
|0|1|1|0|1|1|0|
|0|1|1|1|0|0|0|
|0|1|1|1|0|1|1|
|0|1|1|1|1|0|1|
|0|1|1|1|1|1|1|
|1|0|0|0|0|0|1|
|1|0|0|0|0|1|0|
|1|0|0|0|1|0|0|
|1|0|0|0|1|1|0|
|1|0|0|1|0|0|1|
|1|0|0|1|0|1|0|
|1|0|0|1|1|0|0|
|1|0|0|1|1|1|1|
|1|0|1|0|0|0|1|
|1|0|1|0|0|1|0|
|1|0|1|0|1|0|1|
|1|0|1|0|1|1|0|
|1|0|1|1|0|0|1|
|1|0|1|1|0|1|0|
|1|0|1|1|1|0|1|
|1|0|1|1|1|1|1|
|1|1|0|0|0|0|1|
|1|1|0|0|0|1|1|
|1|1|0|0|1|0|0|
|1|1|0|0|1|1|0|
|1|1|0|1|0|0|1|
|1|1|0|1|0|1|1|
|1|1|0|1|1|0|0|
|1|1|0|1|1|1|1|
|1|1|1|0|0|0|1|
|1|1|1|0|0|1|1|
|1|1|1|0|1|0|1|
|1|1|1|0|1|1|0|
|1|1|1|1|0|0|1|
|1|1|1|1|0|1|1|
|1|1|1|1|1|0|1|
|1|1|1|1|1|1|1|

s1 s0 being 0 0 always outputs a <br>
similarly s1 s0 being 0 1 always outputs b <br>
s1 s0 ~ 1 0 outputs c <br>
and s1 s0 ~ 1 1 outputs d <br>
Therefore, from the above truth table we see that a Mux selects "lines" as outputs. <br>


### To run it on your system (Linux)
Download the Repo/Files and then follow these instructions

Navigate to Current Directory (where the files are stored) and execute the follwing in any <u>**linux shell**</u>:
```shell
iverilog -o  mux41 mux41.v mux41testbench.v
sleep 1
vvp mux41
sleep 1
gtkwave mux41.vcd #optional
```
> Files created from the above commands: `mux41` & `mux41.vcd` in the cwd/pwd

Thank You\
alphanumeric9

> "Never stop learning. Those who stop learning, stop living." - Prime Newtons @ YouTube