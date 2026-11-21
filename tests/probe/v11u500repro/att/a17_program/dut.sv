// v11u500 attack: program with a type parameter.
program prg #(parameter type d_t = logic [5:0]);
  localparam int PW = $bits(d_t);
endprogram
module dut(output logic o);
  prg p0 ();
  prg #(.d_t(logic [10:0])) p1 ();
  assign o = '0;
endmodule
