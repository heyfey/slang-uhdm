module dut #(parameter bit EN = 1) (output logic [63:0] o);
  typedef union packed { logic [7:0] value; } u_t;
  wire [7:0] a = 8'hAC;
  if (EN) begin : g
    assign o = u_t'(a);
  end else begin : h
    assign o = '0;
  end
endmodule
