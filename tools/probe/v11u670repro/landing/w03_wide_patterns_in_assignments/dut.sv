module top(input logic s, output logic [95:0] a, output logic [95:0] b, output logic [95:0] c);
  typedef logic [95:0] w_t;
  function automatic w_t f(input w_t v = '{default: 1'b1});
    return v;
  endfunction
  assign a = w_t'('{default: 1'b1});
  always_comb begin
    b = '{default: 1'b0};
    if (s) b = '{default: 1'b1};
  end
  assign c = f();
endmodule
