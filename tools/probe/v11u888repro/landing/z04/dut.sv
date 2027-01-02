// landing 888 z04: DPI imports and exports of functions and tasks with several formal shapes
module dut (input clk, output int r);
  import "DPI-C" function int f_plain(input int a, input int b);
  import "DPI-C" pure function real f_pure(input real x);
  import "DPI-C" context function void f_ctx(input string s, output int o);
  import "DPI-C" c_name = function longint f_named(input byte b);
  import "DPI-C" function void f_open(input int v [], output bit [7:0] w []);
  import "DPI-C" function chandle f_handle();
  import "DPI-C" task t_imp(input logic [7:0] d);
  export "DPI-C" function g_exp;
  export "DPI-C" task t_exp;
  function int g_exp(input int a);
    return a + 1;
  endfunction
  task t_exp(input bit [3:0] v);
    r = v;
  endtask
  initial r = f_plain(1, 2);
endmodule
