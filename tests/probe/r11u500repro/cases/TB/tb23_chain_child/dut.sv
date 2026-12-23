// r11u500 TB: chained default in a child: override of the head only, of the chained one, of none.
module child #(parameter type id_t = logic [1:0], parameter type rid_t = id_t) (output logic o);
  localparam int D = $bits(rid_t);
  assign o = '0;
endmodule
module dut(output logic o1, o2, o3);
  child u1 (.o(o1));
  child #(.id_t(logic [4:0])) u2 (.o(o2));
  child #(.rid_t(logic [6:0])) u3 (.o(o3));
endmodule
