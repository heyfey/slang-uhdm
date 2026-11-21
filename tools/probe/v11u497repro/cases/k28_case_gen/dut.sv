module dut(output int y);
  function automatic int f(int x);
    int t;
    t = 1;
    return t + x;
  endfunction
  case (f(1))
    2: begin : A assign y = 1; end
    default: begin : B assign y = 0; end
  endcase
endmodule
