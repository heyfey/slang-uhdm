module child(output logic [3:0] b = 4'h9);
endmodule
module dut(output [11:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    child u(.b(o[4*i+:4]));
  end
endmodule
