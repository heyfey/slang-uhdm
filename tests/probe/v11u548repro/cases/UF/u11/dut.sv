typedef enum logic [1:0] { R, G, B } c_t;
function automatic c_t f1(input c_t arr [3]);
  return arr[2];
endfunction
module dut(input logic [1:0] x, output c_t f);
  c_t a [3];
  always_comb begin
    a = '{default: c_t'(x)};
    f = f1(a);
  end
endmodule
