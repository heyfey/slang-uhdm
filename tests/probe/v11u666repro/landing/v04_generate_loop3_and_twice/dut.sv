module ch(input logic [3:0] a, output logic [3:0] y);
  always_comb begin
    var [3:0] t;
    t = a;
    y = t;
  end
endmodule
module top(input logic [3:0] a, output logic [3:0] o [5]);
  for (genvar g = 0; g < 3; g++) begin : l
    always_comb begin
      var [3:0] t;
      t = a;
      o[g] = t;
    end
  end
  ch c3 (.a(a), .y(o[3]));
  ch c4 (.a(a), .y(o[4]));
endmodule
