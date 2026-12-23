module sub #(parameter W = 8) (output logic [7:0] y);
  function automatic logic [7:0] f(input logic [7:0] m);
    logic [W-1:0] r;
    r = '1;
    r = r & m;
    return r[7:0];
  endfunction
  assign y = f(8'h5);
endmodule
module dut(output logic [7:0] y1, y2);
  sub #(.W(16)) u1(.y(y1));
  sub #(.W(12)) u2(.y(y2));
endmodule
