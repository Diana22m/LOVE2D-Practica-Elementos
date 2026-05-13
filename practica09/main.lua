function love.load()
    ox1 =1
    oy1 =100

    nax1 =1
    nay1 =100

    nax2 =800
    nay2 =300


    w=15 ---tamaño de particulas
    v1=10 ---velocidad 
    canalna1 = 200

    sentido = 1
    sentido2 = 2

    figuras = {}

    ---creacion de los circulos 

    for i = 1, 10 do
        table.insert(figuras,{

            ---posicion aleatoria
            x = math.random(50, 750),
            y = math.random(50, 550),
            radio = math.random(10, 25),
            dx = math.random(-4, 4),    ---velocidad
            dy = math.random(-4, 4),
            r = math.random(),      ---colores
            g = math.random(),
            b = math.random()


        })
    end


end

-- Increase the size of the rectangle every frame.
function love.update(dt)
    ----baja canal
    if love.keyboard.isDown("a") then
        canalna1 = canalna1 + 40*dt
    end
    --sube canal
    if love.keyboard.isDown("q") then
       canalna1 = canalna1 - 40*dt
    end

    
    if ox1 < 800 then

        if ox1 > 350 and ox1<450 then
    	    ox1= ox1+50*dt
        else 
            ox1= ox1+2
        end
            
    else
        ox1=-100            ---se reinicia la posicion
    
    end
     
     for i, figura in ipairs(figuras) do

        -- Actualizar posiciones
        figura.x = figura.x + figura.dx
        figura.y = figura.y + figura.dy

        -- Rebote horizontal
        if figura.x - figura.radio <= 0 or
           figura.x + figura.radio >= 800 then

            figura.dx = -figura.dx
        end

        -- Rebote vertical
        if figura.y - figura.radio <= 0 or
           figura.y + figura.radio >= 600 then

            figura.dy = -figura.dy
        end
    end
    ----hace movimineto na
    rebote1()
    rebote2()
    

end

----dibujos de los elementos 



function love.draw()
    -- In versions prior to 11.0, color component values are (0, 102, 102)
    love.graphics.setColor(0.1, 0.1, 0.3)
    love.graphics.rectangle("fill", 350, 1, 100, 800)
    dibujaO2(ox1,oy1,w)
    dibujaNa(nax1,nay1,w)
    dibujaNa(nax2,nay2,w)
    
    for i, figura in ipairs(figuras) do

        love.graphics.setColor(
            figura.r,
            figura.g,
            figura.b
        )

        love.graphics.circle(
            "fill",
            figura.x,
            figura.y,
            figura.radio
        )
    end
    

    dibujacanaNa(canalna1)
end


function dibujaO2(x,y,w)
    love.graphics.setColor(0.9, 0.1, 0.1)
    love.graphics.circle("fill", x, y, w)
    love.graphics.setColor(1.0, 1.0, 1.0)
    love.graphics.print("O2", x-w/2, y-w/2, 0 , 1, 1)
end 

function dibujaNa(x,y,w)
    love.graphics.setColor(0.0, 0.2, 0.9)
    love.graphics.circle("fill", x, y, w)
    love.graphics.setColor(1.0, 1.0, 1.0)
    love.graphics.print("Na", x-w/2, y-w/2, 0 , 1, 1)
end
function dibujacanaNa(y)
    love.graphics.setColor(0.0, 0.2, 0.2)
    love.graphics.rectangle("fill", 340, y-30, 120,60)
end

function rebote1()
    if sentido == 1 then
    if nax1 < 800 then
        if nax1 > 350 and nax1 <450 then    
      	    if nay1>canalna1-20 and nay1<canalna1+20 then
                nax1= nax1+v1
            else
                sentido =2  
                nax1= nax1-10 
            end
        else
        
        nax1= nax1+v1   
        end  
        --y=y+v1
      else
      sentido =2  
      nax1= nax1-10 
      nay1=nay1+10 
      if nay1>500  then
        nay1=10 
      end 
    end
   end
   if sentido == 2 then
    if nax1 > 2 then
      if nax1 > 350 and nax1 <450 then    
      	    if nay1>canalna1-20 and nay1<canalna1+20 then
                nax1= nax1-v1
            else
                sentido =1
                nax1=nax1+10   
            end
        else

        nax1= nax1-v1
        end
      else
      sentido =1 
      nay1=nay1+10 
      if nay1>500  then
        nay1=10 
      end 
    end
   end
end

function rebote2()
    if sentido2 == 1 then
    if nax2 < 800 then
        if nax2 > 350 and nax2 <450 then    
      	    if nay2>canalna1-20 and nay2<canalna1+20 then
                nax2= nax2+v1
            else
                sentido2 =2  
                nax2= nax2-10 
            end
        else
        
        nax2= nax2+v1   
        end  
        --y=y+v1
      else
      sentido2 =2  
      nax2= nax2-10 
      nay2=nay2+10 
      if nay2>500  then
        nay2=10 
      end 
    end
   end
   if sentido2 == 2 then
    if nax2 > 2 then
      if nax2 > 350 and nax2 <450 then    
      	    if nay2>canalna1-20 and nay2<canalna1+20 then
                nax2= nax2-v1
            else
                sentido2 =1
                nax2=nax2+10   
            end
        else

        nax2= nax2-v1
        end
      else
      sentido2 =1 
      nay2=nay2+10 
      if nay2>500  then
        nay2=10 
      end 
    end
   end
end