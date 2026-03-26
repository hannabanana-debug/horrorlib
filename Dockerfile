FROM python

WORKDIR /backend

EXPOSE 8000

COPY requirements.txt .
RUN pip install -r requirements.txt 

COPY . .

#CMD ["python", "\backend\api.py"]

ENTRYPOINT [ "bash", "-c" ]
#nimmt nächste zeile und behandelt das wie cmd befehl

CMD [ "uvicorn backend.api:app --port 8000" ]

#docker run -p 8000:8000 api .