module ch(input logic [3:0] a, output logic [3:0] y);
  always_comb begin
    y = 'h0;
    l1: if (a[0]) y = 'h5;
    l2: for (int i = 0; i < 2; i++) y = y + 'd1;
  end
endmodule
module top(input logic [3:0] a, output logic [3:0] o [5]);
  for (genvar g = 0; g < 3; g++) begin : l
    ch c (.a(a), .y(o[g]));
    logic [3:0] w;
    always_comb begin
      w = a;
      lg: if (a[g]) w = 4'd1;
    end
  end
  ch c3 (.a(a), .y(o[3]));
  ch c4 (.a(~a), .y(o[4]));
endmodule
