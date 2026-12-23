// § pasteJoinedWrittenEnd803
`define NOT_SET(OP) (!(k & NO``OP))
package p;
  localparam int NOEEEEE = 2, NOFFFFFF = 4;
  class c;
    int k;
    function bit f();
      if (`NOT_SET(EEEEE)) return 1;
      return `NOT_SET(FFFFFF);
    endfunction
  endclass
endpackage
module top; endmodule
