typedef enum { NONE = 0, LOW = 100 } verb_t;
class comp;
  verb_t detail;
  extern function bit en();
endclass
function bit comp::en();
  return (detail != LOW);
endfunction
module top;
  comp h; initial h = new;
endmodule
