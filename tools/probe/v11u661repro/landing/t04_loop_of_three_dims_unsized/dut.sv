module top(input logic clk, input logic [3:0] d, output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    typedef struct packed { logic a; logic b; } in_t;
    typedef struct packed { in_t ['d1:0] arr; in_t one; } out_t;
    out_t v;
    assign v = {d, d[1:0]};
    assign o[i] = v.arr[1].a ^ v.one.b;
  end
endmodule
