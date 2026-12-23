module top(input logic [3:0] a, output logic [3:0] o);
  initial begin
    fork
      begin
        var [3:0] x;
        x = a;
        o = x;
      end
    join
  end
endmodule
