class C #(parameter Q = 102);
  static function logic [63:0] get(); return Q; endfunction
endclass
module top(output logic [63:0] qo);
  assign qo = C#("B")::get();
endmodule
