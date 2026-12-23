module dut(output logic [7:0] o);
  typedef struct packed { logic [7:0] f; logic [7:0] g; } s_t;
  if (1) begin : gb
    s_t q;
    assign q.f = 1'b1 ? (8'd2 + 8'd3) : 8'd6;
  end
endmodule
