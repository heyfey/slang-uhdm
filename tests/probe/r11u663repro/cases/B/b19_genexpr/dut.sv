module child #(parameter bit [2:0] R = 3'b100) (output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = R[2-i];
  end
endmodule
module dut(output logic [2:0] o);
  child u (.o(o));
endmodule
