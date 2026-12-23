// r11u500 TB: a type parameter whose DEFAULT reads a value parameter the parent overrides.
module child #(parameter int W = 2, parameter type id_t = logic [W-1:0]) (output logic o);
  localparam int D = $bits(id_t);
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  child u1 (.o(o1));
  child #(.W(5)) u2 (.o(o2));
endmodule
