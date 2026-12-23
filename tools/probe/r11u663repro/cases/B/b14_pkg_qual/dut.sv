package p;
  parameter bit [2:0] K = 3'b101;
endpackage
module child (output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = p::K[i];
  end
endmodule
module dut(output logic [2:0] o);
  child u (.o(o));
endmodule
