module child #(parameter bit [2:0] R = 3'b101) (input logic [2:0] a, output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = R[i] & a[i];
  end
endmodule
module dut(input logic [2:0] a, output logic [2:0] o);
  child u (.a(a), .o(o));
endmodule
