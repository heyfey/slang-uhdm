module child #(parameter bit [2:0] R = 3'b101) (output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = R[i+:1];
  end
endmodule
module dut(output logic [2:0] o);
  child u (.o(o));
endmodule
