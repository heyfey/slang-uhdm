module top(input s, input n, input [7:0] i, output [15:0] o);
  localparam [7:0] P = 8'h0f;
  typedef enum logic [7:0] {A = 8'h01, B = 8'h02} e_t;
  typedef struct packed {logic [7:0] a;} st_t;
  wire [7:0] w;
  assign w = i;
  logic [7:0] v;
  always_comb v = i;
  st_t st;
  assign st.a = i;
  function [7:0] f;
    input N;
    input [7:0] D;
    begin
      f = N ? D : {4'h0, D[3:0]};
    end
  endfunction
  function [7:0] g;
    input [7:0] X;
    g = X;
  endfunction
  sub u(.a((f(n, i) & 8'hff) | 8'h01), .y(o));
endmodule
module sub(input [15:0] a, output [15:0] y);
  assign y = a;
endmodule
