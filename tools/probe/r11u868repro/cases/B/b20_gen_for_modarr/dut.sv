package pkg;
  typedef struct packed { logic a, b; } st_t;
endpackage
module sub(input wire i, output wire o);
  assign o = i;
endmodule
module top(input wire [3:0] i, output wire [3:0] o);
  for (genvar k = 0; k < 2; k++) begin : g
    sub u [$bits(pkg::st_t)-1:0] (.i(i[2*k+:2]), .o(o[2*k+:2]));
  end
endmodule
