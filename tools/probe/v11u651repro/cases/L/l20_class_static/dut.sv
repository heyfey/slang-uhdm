class C;
  static function int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
endclass
module top(output logic [31:0] o);
  localparam int unsigned P = C::fw(1);
  assign o = P;
endmodule
