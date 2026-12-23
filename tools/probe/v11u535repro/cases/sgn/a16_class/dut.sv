class C #(parameter signed K = -2);
  static function int get(); return K; endfunction
endclass
module dut(output int y0, y1);
  assign y0 = C#()::get();
  assign y1 = C#(-5)::get();
endmodule
