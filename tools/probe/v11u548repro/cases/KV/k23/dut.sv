module m #(parameter int P = $bits(logic [5:0])) (output logic [P-1:0] o);
  assign o = '0;
endmodule
module dut (output logic [5:0] o, output logic [2:0] q);
  m u (.o(o));
  m #(.P($bits(bit [2:0]))) v (.o(q));
endmodule
