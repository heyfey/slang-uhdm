// v11u572 § unsignedConcatArgKept572: attack case
module dut (output logic o);
  logic [$unsigned({4'h3}):0] v;
  assign v = '0;
  assign o = v[0];
endmodule
