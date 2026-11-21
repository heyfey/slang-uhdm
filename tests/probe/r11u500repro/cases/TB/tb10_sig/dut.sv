// r11u500 TB: `$bits` of a PORT declared over a type parameter (Surelog 84bc612985).
module child #(parameter type req_t = logic) (input req_t r, output logic o);
  localparam int D = $bits(r);
  assign o = r;
endmodule
module dut(input logic [5:0] r, output logic o1, o2);
  child #(.req_t(logic [5:0])) u1 (.r(r), .o(o1));
  child u2 (.r(r[0]), .o(o2));
endmodule
