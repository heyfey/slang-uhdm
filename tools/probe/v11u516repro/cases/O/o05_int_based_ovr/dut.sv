module sub #(parameter int W = 8'h08) (output logic [3:0] y);
  function automatic logic [3:0] f(input logic [3:0] m);
    logic [W-1:0] r;
    r = '0;
    r = r | m;
    return r[3:0];
  endfunction
  assign y = f(4'h5);
endmodule
module dut(output logic [3:0] y1, y2);
  sub #(.W(16)) u1(.y(y1));
  sub u2(.y(y2));
endmodule
