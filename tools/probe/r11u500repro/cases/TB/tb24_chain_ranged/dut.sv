// r11u500 TB: default built over another type parameter (`id_t [1:0]`).
module child #(parameter type id_t = logic [1:0], parameter type rt_t = id_t [1:0]) (output logic o);
  localparam int D = $bits(rt_t);
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  child u1 (.o(o1));
  child #(.id_t(logic [3:0])) u2 (.o(o2));
endmodule
