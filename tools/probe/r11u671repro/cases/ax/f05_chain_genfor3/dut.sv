parameter int unsigned ZB = 6;
module dut (output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [31:ZB] v;
    assign v = '0;
    assign o[i] = v[6];
  end
endmodule
