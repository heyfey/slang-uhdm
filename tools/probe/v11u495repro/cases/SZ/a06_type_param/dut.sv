module a06_sub #(parameter type T = logic [3:0]) ();
  logic [7:0] a [$bits(T)];
  wire  [7:0] w [$bits(T)];
  localparam int TB = $bits(T);
  logic [7:0] b [TB];
endmodule
module a06_type_param ();
  a06_sub u0 ();
  a06_sub #(.T(logic [5:0])) u1 ();
endmodule
