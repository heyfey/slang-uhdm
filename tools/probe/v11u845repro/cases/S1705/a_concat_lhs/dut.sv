module top(output logic [7:0] o);
  function [7:0] f(input [7:0] value);
    reg signed [2:0] tmp1, tmp2;
    begin
      {tmp1, tmp2} = {value[2:0], value[6:4]};
      f[7:4] = tmp1;
      f[3:0] = tmp2;
    end
  endfunction
  localparam [7:0] res = f(8'h5a);
  assign o = res;
endmodule
