class C #(parameter int N = 2);
  static function int f(int k);
    return N + k;
  endfunction
endclass
module top (output logic [7:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [7:0] t;
    assign t = C#(4)::f(i);
  end
  assign y = g[1].t;
endmodule
