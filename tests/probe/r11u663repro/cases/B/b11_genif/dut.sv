module child #(parameter bit [2:0] R = 3'b101) (output logic [2:0] o);
  if (1) begin : g
    assign o[0] = R[0];
  end
endmodule
module dut(output logic [2:0] o);
  child u (.o(o));
endmodule
