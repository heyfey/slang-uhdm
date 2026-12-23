// § timeLitScaled505 § timeLitModuleUnit505 (r11u505: generate, task, program and class scopes)
`timescale 1ps/1fs
module top;
  class C;
    function time f();
      return 13ns;
    endfunction
  endclass
endmodule
