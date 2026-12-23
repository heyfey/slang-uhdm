// rank 16 control: T overridden to a logic vector typedef, N overridden (pass 120's face).
module leaf #(parameter int unsigned N = 2, parameter type T = logic) (
  input T [N-1:0] i, output T o);
  assign o = i[0];
endmodule
module dut (input logic [11:0] i, output logic [3:0] o);
  typedef logic [3:0] v_t;
  leaf #(.N(3), .T(v_t)) u (.i(i), .o(o));
endmodule
