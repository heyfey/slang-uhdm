typedef struct packed { logic [1:0] a; logic b; } s3_t;
module top #(parameter bit EN = 1) (input logic [2:0] d, output logic [5:0] o);
  if (EN) begin : g
    s3_t [1:0] r [2];
    assign r[0] = {d, d};
    assign r[1] = {~d, d};
    assign o = r[d[0]];
  end else begin : h
    assign o = '0;
  end
endmodule
