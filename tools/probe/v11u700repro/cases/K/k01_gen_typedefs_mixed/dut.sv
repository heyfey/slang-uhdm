module blk #(parameter int W = 8, parameter int D = 2) (input logic [W-1:0] i, output logic [W-1:0] o);
  logic [W-1:0] acc [D+1];
  assign acc[0] = i;
  for (genvar g = 0; g < D; g++) begin : st
    typedef logic [W-1:0] word_t;
    typedef logic flag_t;
    typedef logic [1:0][W/2-1:0] half2_t;
    typedef word_t alias_t;
    typedef bit [3:0] nib_t;
    word_t v;
    wire word_t n;
    flag_t f = 1'b0;
    half2_t h;
    alias_t a;
    nib_t b = 4'h3;
    function automatic word_t inv(word_t x);
      word_t r;
      r = ~x;
      return r;
    endfunction
    assign v = inv(acc[g]);
    assign n = v;
    assign h = half2_t'(n);
    assign a = {h[0], h[1]};
    if (g == 0) begin : first
      typedef logic [W-1:0] inner_t;
      inner_t t;
      assign t = a ^ {W{f}};
      assign acc[g+1] = t;
    end else begin : rest
      assign acc[g+1] = a ^ W'(b);
    end
  end
  assign o = acc[D];
endmodule
module top (input logic [7:0] i, input logic [3:0] j, output logic [7:0] o, output logic [3:0] p);
  blk #(.W(8), .D(2)) u0 (.i(i), .o(o));
  blk #(.W(4), .D(3)) u1 (.i(j), .o(p));
endmodule
