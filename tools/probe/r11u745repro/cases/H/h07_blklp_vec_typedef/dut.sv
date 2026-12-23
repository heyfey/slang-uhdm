module dut (output logic q);
  typedef logic [5:0] pa_t;
  if (1) begin : g
    localparam pa_t C = 6'd2;
    assign q = 1'b1;
  end
endmodule
