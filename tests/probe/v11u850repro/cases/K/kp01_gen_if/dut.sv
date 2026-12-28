class C #(parameter int N = 2);
  static function int f(int k);
    return N + k;
  endfunction
endclass
module top (output logic [7:0] y);
  if (1) begin : g
    logic [7:0] t;
    assign t = C#(4)::f(1);
  end
  assign y = g.t;
endmodule
