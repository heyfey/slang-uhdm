module sub (input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module dut(input logic [4:0] x, output logic y);
  typedef struct packed { logic [3:0] f; logic g; } st_t;
  if (1) begin : gb
    st_t r;
    assign r = x;
    sub u (.a(r.f), .y(y));
  end
endmodule
