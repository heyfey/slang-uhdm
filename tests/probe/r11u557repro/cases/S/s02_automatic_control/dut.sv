// § requireConstantEval557 control: the same body in an AUTOMATIC function
module dut (output [15:0] y);
  function automatic [15:0] f(input [3:0] n);
    integer k;
    begin
      f = 0;
      for (k = 0; k < 3; k = k + 1) f = f + 16'd4;
    end
  endfunction
  assign y = f(4'd1);
endmodule
