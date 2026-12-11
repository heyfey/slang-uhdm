module child #(parameter bit [2:0] R = 3'b000) (output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = R[i];
  end
endmodule
module dut(output logic [2:0] o, output logic [2:0] o2);
  child #(.R(3'b101)) u (.o(o));
  child #(.R(3'b011)) u2 (.o(o2));
endmodule
