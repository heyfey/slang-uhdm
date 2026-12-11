module child (output logic [2:0] o);
  localparam bit [2:0] R = 3'b101;
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = R[i];
  end
endmodule
module dut(output logic [2:0] o);
  child u (.o(o));
endmodule
