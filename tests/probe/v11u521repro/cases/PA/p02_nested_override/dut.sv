module leaf #(parameter A = 1) (output [31:0] y);
  function integer f;
    input integer x;
    integer t;
    begin
      if (x > 2) t = 7;
      else t = 8;
      f = t;
    end
  endfunction
  localparam R = A + 0;
  localparam L = f(R);
  assign y = L;
endmodule
module mid #(parameter W = 1) (output [31:0] y);
  leaf #(.A(W * 2)) l(.y(y));
endmodule
module dut(output [31:0] y1, output [31:0] y2);
  mid #(.W(3)) m1(.y(y1));
  mid m2(.y(y2));
endmodule
