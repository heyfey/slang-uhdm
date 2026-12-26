class C #(parameter Q = "A");
  static function logic [63:0] get(); return Q; endfunction
endclass
module top(output logic [63:0] qo);
  assign qo = C#(5)::get();
endmodule
