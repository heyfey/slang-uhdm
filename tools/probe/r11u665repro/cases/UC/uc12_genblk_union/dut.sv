module dut (output logic [63:0] o);
  wire [7:0] a = 8'hAC;
  if (1) begin : g
    typedef union packed { logic [7:0] value; } u_t;
    assign o = u_t'(a);
  end
endmodule
