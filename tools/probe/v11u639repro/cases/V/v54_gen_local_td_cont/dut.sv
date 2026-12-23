module dut (output logic [7:0] o);
  if (1) begin : g
    typedef struct packed { logic [3:0] a; logic [3:0] b; } gs_t;
    assign o = gs_t'{a: 4'd2, default: '0};
  end
endmodule
