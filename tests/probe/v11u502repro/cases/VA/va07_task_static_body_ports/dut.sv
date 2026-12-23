// v11u502 VA: a static task with a body port, a written-static array and a written-automatic one.
module top;
  task t;
    input [7:0] x;
    static reg [7:0] mem [0:3];
    automatic reg [7:0] tmp [0:1];
    begin
      mem[x[1:0]] = x; tmp[0] = mem[0];
    end
  endtask
  initial t(8'd5);
endmodule
