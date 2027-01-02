// landing 887 z03: values from an array parameter, a struct parameter, a package parameter and a constant function
package pk;
  parameter P = 7;
  localparam int Q [0:2] = '{4, 5, 6};
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } pair_t;
  localparam pair_t R = '{hi: 4'd2, lo: 4'd3};
  function automatic int twice(input int v); return v * 2; endfunction
endpackage
module dut (input [pk::P:0] a, output [pk::Q[1]:0] b, output [pk::R.lo:0] c, output [pk::twice(3):0] d);
  localparam int E [2:0] = '{10, 20, 30};
  localparam F = E[2];
  localparam G = pk::Q[0] + pk::P;
  localparam H = pk::twice(pk::P);
  wire [F:0] w0;
  wire [G:0] w1;
  wire [H-1:0] w2;
  assign b = a[pk::Q[1]:0];
  assign c = a[3:0];
  assign d = a[pk::twice(3):0];
endmodule
