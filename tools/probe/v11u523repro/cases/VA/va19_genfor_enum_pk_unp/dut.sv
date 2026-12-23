typedef enum logic [1:0] { E0, E1, E2 } e_t;
module top(input logic [3:0] d, output logic [7:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    e_t [1:0] a [2];
    assign a[0] = d ^ i;
    assign a[1] = ~d;
    assign o[i*4 +: 4] = a[d[i]];
  end
endmodule
