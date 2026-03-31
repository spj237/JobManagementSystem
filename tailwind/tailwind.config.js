 /** @type {import('tailwindcss').Config} */
export default {
   content: ["../src/main/webapp/WEB-INF/view/candidates/**/*.{html,js}",
"../src/main/webapp/WEB-INF/view/candidates/**/*.jsp" ,
"../src/main/webapp/WEB-INF/view/admin/**/*.jsp" ,
"../src/main/webapp/WEB-INF/view/admin/**/*.{html,js}",
"./tailwind/**/*.css"
],safeList:[
'clipright',


],
/* .clipright{
     transform-origin: bottom right;
    transform: rotate(50deg);
   background-color: rgba(0, 204, 204);

  } */
   theme: {
     extend: {
      colors:{
        bluish:'#20639B',
        greenish:'#00CCCC',
        blackish:'rgb(75, 85, 99)',
       grayy:'#6B7280',
       bluee:'#3B82F6',
       skyBlue:'#0EA5E9',
       greenn:'#10B981',
       redd:'#EF4444',
       emeraldGreen:'#059669',
       orangee:'#F97316',
       yelloww:'#FACC15',
      },
      screens:{
        xs:'450px',
        lgs:'1280px',
        lg:'900px',
        mini:'340px',
        mid:'830px',
        min:'730px'
      }
     },
   },
   plugins: [
    function({ addUtilities }){
      addUtilities({
        '.clipright':{
    'transform-origin': 'bottom right',
    'transform':'rotate(50deg)',
    'background-color':'rgba(0, 204, 204)',
  }
      })
    }
   ],
 }
